#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface PaperSettings : NSObject

- (instancetype)init NS_UNAVAILABLE;
+ (void)registerDefaults;
+ (BOOL)keepImages;
+ (BOOL)keepLinks;
+ (BOOL)keepLinksPrefix;

@end

NS_ASSUME_NONNULL_END
