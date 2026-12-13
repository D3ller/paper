#import "PaperSettings.h"
#import "Settings.h"
#import <Foundation/Foundation.h>

@implementation PaperSettings

+ (void)registerDefaults {
  NSUserDefaults *userDefault = [NSUserDefaults standardUserDefaults];
  [userDefault registerDefaults:@{
    PaperKeepImageKey : @YES,
    PaperKeepLinkKey : @YES,
    PaperKeepLinkPrefixKey : @YES
  }];
}

+ (BOOL)keepImages {
  return [[NSUserDefaults standardUserDefaults] boolForKey:PaperKeepImageKey];
}

+ (BOOL)keepLinks {
  return [[NSUserDefaults standardUserDefaults] boolForKey:PaperKeepLinkKey];
}

+ (BOOL)keepLinksPrefix {
  return
      [[NSUserDefaults standardUserDefaults] boolForKey:PaperKeepLinkPrefixKey];
}

@end
