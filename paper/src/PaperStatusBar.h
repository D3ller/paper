#import <Foundation/Foundation.h>

#import "PaperStatusBarDelegate.h"

NS_ASSUME_NONNULL_BEGIN

@interface PaperStatusBar : NSObject

@property (nonatomic, weak, readonly) id<PaperStatusBarDelegate> delegate;

- (instancetype)initWithDelegate:(id<PaperStatusBarDelegate>)delegate
    NS_DESIGNATED_INITIALIZER;
- (instancetype)init NS_UNAVAILABLE;

- (void)createStatusBar;

@end

NS_ASSUME_NONNULL_END

