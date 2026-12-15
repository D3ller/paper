#import "PaperCopy.h"
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface PaperDatabase : NSObject

- (instancetype)init NS_UNAVAILABLE;
- (nullable instancetype)initWithPath:(NSString *)databaseURL
    NS_DESIGNATED_INITIALIZER;
- (BOOL)insertObject:(PaperCopy *)paperCopy;

@end

NS_ASSUME_NONNULL_END