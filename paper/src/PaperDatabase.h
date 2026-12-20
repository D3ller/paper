#import <Foundation/Foundation.h>
#import <sqlite3.h>

#import "PaperCopy.h"

NS_ASSUME_NONNULL_BEGIN

@interface PaperDatabase : NSObject

- (instancetype)init NS_UNAVAILABLE;
- (nullable instancetype)initWithPath:(NSString *)databaseURL
    NS_DESIGNATED_INITIALIZER;

- (nullable PaperCopy *)getLastTextObject;
- (NSArray<PaperCopy *> *)recentCopiesWithLimit;

- (BOOL)insertObject:(PaperCopy *)paperCopy;

- (BOOL)deleteObjectWithId:(sqlite3_int64)objectId;
- (BOOL)clearHistory;

- (NSArray<PaperCopy *> *)searchObject:(NSString *)searchTerm type:(PaperCopyType)type;

@end

NS_ASSUME_NONNULL_END