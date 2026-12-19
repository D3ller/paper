#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface PaperLog : NSObject

+ (instancetype)new NS_UNAVAILABLE;
- (instancetype)init NS_UNAVAILABLE;

+ (void)log:(NSString *)message category:(NSString *)category;
+ (void)error:(NSString *)errorMessage category:(nonnull NSString *)category;

@end

NS_ASSUME_NONNULL_END