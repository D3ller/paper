#import "PaperApp.h"
#import "Settings.h"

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

+ (NSURL *)databaseURL {
    NSError *error;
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
