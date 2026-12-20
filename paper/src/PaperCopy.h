#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSUInteger, PaperCopyType) {
  PaperCopyTypeLink = 1,
  PaperCopyTypeImage,
  PaperCopyTypeText,
  PaperCopyTypeFile,
  PaperCopyTypeAll
};

@interface PaperCopy : NSObject

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

- (instancetype)initWithAppName:(nullable NSString *)appName
                           kind:(PaperCopyType)kind
                           path:(nullable NSString *)path
                        content:(nullable NSString *)content
                      timestamp:(NSDate *)timestamp NS_DESIGNATED_INITIALIZER;
- (instancetype)initWithText:(NSString *)content kind:(PaperCopyType)kind
                     appName:(nullable NSString *)appName;
- (instancetype)initWithPath:(NSString *)path kind:(PaperCopyType)kind appName:(nullable NSString *)appName;

@property(nonatomic, assign) int64_t objectId;
@property(nonatomic, copy, nullable, readonly) NSString *appName;
@property(nonatomic, assign, readonly) PaperCopyType kind;

@property(nonatomic, copy, nullable, readonly) NSString *path;
@property(nonatomic, copy, nullable, readonly) NSString *content;

@property(nonatomic, copy, readonly) NSDate *timestamp;

@end

NS_ASSUME_NONNULL_END