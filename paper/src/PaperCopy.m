#import "PaperCopy.h"
#import <Foundation/Foundation.h>

@implementation PaperCopy

- (instancetype)initWithAppName:(nullable NSString *)appName
                           kind:(PaperCopyType)kind
                           path:(nullable NSString *)path
                        content:(nullable NSString *)content
                      timestamp:(NSDate *)timestamp {
  self = [super init];
  if (self) {
    _appName = [appName copy];
    _kind = kind;
    _path = [path copy];
    _content = [content copy];
    _timestamp = [timestamp copy];
  }
  return self;
}

- (instancetype)initWithText:(NSString *)content
                        kind:(PaperCopyType)kind
                     appName:(nullable NSString *)appName {
  return [self initWithAppName:appName
                          kind:kind
                          path:nil
                       content:content
                     timestamp:[NSDate date]];
}

- (instancetype)initWithPath:(NSString *)path
                        kind:(PaperCopyType)kind
                     appName:(nullable NSString *)appName {
  return [self initWithAppName:appName
                          kind:kind
                          path:path
                       content:nil
                     timestamp:[NSDate date]];
}

- (NSString *)description {
    return [NSString stringWithFormat:@"appName: %@\nkind: %ld\npath: %@\ncontent: %@\ntimestamp: %@", _appName, _kind, _path, _content, _timestamp];
}

@end
