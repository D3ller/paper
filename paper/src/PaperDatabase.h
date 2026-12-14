#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface PaperDatabase : NSObject

- (instancetype)init NS_UNAVAILABLE;
- (nullable instancetype)initWithPath:(NSString*)databaseUR NS_DESIGNATED_INITIALIZER;

@end

NS_ASSUME_NONNULL_END