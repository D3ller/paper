#import <Foundation/Foundation.h>

@protocol PaperStatusBarDelegate <NSObject>

- (void)statusBarRequestHistory;
- (void)statusBarRequestSettings;

@end