#import "PaperApp.h"
#import "Settings.h"
#import <Foundation/Foundation.h>

@interface PaperApp ()
+ (nullable NSString *)infoValueForKey:(NSString *)key;
@end

@implementation PaperApp

+ (NSString *)appName {
  return [self infoValueForKey:@"CFBundleName"] ?: PaperFallbackName;
}

+ (NSString *)appVersion {
  return [self infoValueForKey:@"CFBundleShortVersionString"]
             ?: PaperFallbackVersion;
}

+ (NSString *)appBundleId {
  return [self infoValueForKey:@"CFBundleIdentifier"] ?: PaperFallbackAppId;
}

+ (nullable NSURL *)logURL {
  NSError *error = nil;
  NSString *appLogDirectory =
      [[NSString stringWithFormat:@"~/Library/Logs/%@", [self appBundleId]]
          stringByExpandingTildeInPath];
  NSFileManager *fileManager = [NSFileManager defaultManager];

  BOOL success = [fileManager createDirectoryAtPath:appLogDirectory
                        withIntermediateDirectories:YES
                                         attributes:nil
                                              error:&error];

  if (!success) {
    return nil;
  }

  NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
  formatter.dateFormat = @"yyyy-MM-dd";
  NSString *fileName = [NSString
      stringWithFormat:@"%@.log", [formatter stringFromDate:[NSDate date]]];

  NSString *fullPath =
      [appLogDirectory stringByAppendingPathComponent:fileName];
  return [NSURL fileURLWithPath:fullPath];
}

+ (NSURL *)databaseURL {
  NSError *error = nil;
  NSURL *support = [[NSFileManager defaultManager]
        URLForDirectory:NSApplicationSupportDirectory
               inDomain:NSUserDomainMask
      appropriateForURL:nil
                 create:YES
                  error:&error];
  NSURL *dir = [support URLByAppendingPathComponent:[self appBundleId]];
  [[NSFileManager defaultManager] createDirectoryAtURL:dir
                           withIntermediateDirectories:YES
                                            attributes:nil
                                                 error:&error];
  NSURL *dbURL = [dir URLByAppendingPathComponent:@"paper.db"];
  return dbURL;
}

+ (NSString *)infoValueForKey:(NSString *)key {
  NSBundle *bundle = [NSBundle mainBundle];
  return [bundle objectForInfoDictionaryKey:key];
}

@end
