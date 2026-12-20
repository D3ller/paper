#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface PaperApp : NSObject

- (instancetype)init NS_UNAVAILABLE;
+ (NSString *)appName;
+ (NSString *)appVersion;
+ (NSURL *)databaseURL;
+ (nullable NSURL *)logURL;

@end

NS_ASSUME_NONNULL_END
