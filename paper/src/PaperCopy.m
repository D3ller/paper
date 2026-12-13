#import "PaperCopy.h"
#import <Foundation/Foundation.h>

@implementation PaperCopy

- (instancetype)initWithText:(NSString *)content
                        kind:(PaperCopyType)kind
                     appName:(nullable NSString *)appName {
  NSParameterAssert(kind == PaperCopyTypeText || kind == PaperCopyTypeLink);
  self = [super init];
  if (self) {
    _content = [content copy];
    _kind = kind;
    _appName = [appName copy];
    _timestamp = [NSDate date];
  }
  return self;
}

- (instancetype)initWithPath:(NSString *)path kind:(PaperCopyType)kind appName:(nullable NSString *)appName {
  NSParameterAssert(kind == PaperCopyTypeFile || kind == PaperCopyTypeImage);
  self = [super init];
  if (self) {
    _path = [path copy];
    _kind = kind;
    _appName = [appName copy];
    _timestamp = [NSDate date];
  }
  return self;
}

@end
