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

+ (NSString *)infoValueForKey:(NSString *)key {
  NSBundle *bundle = [NSBundle mainBundle];
  return [bundle objectForInfoDictionaryKey:key];
}

@end
