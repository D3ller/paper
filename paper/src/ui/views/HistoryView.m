#import "HistoryView.h"
#import "../Theme.h"

@implementation HistoryView

- (instancetype)initWithFrame:(NSRect)frameRect {
  self = [super initWithFrame:frameRect];
  if (self) {    
      NSView *view = [[NSView alloc] initWithFrame:frameRect];
      view.wantsLayer = YES;
      view.layer.cornerRadius = 26;
      view.layer.cornerCurve = kCACornerCurveContinuous;
      view.layer.masksToBounds = YES;
    
      NSVisualEffectView *blur =
          [[NSVisualEffectView alloc] initWithFrame:view.bounds];
      blur.material = NSVisualEffectMaterialUnderWindowBackground;
      blur.blendingMode = NSVisualEffectBlendingModeBehindWindow;
      blur.state = NSVisualEffectStateActive;
      blur.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
      [view addSubview:blur];
    
      NSView *scrim = [[NSView alloc] initWithFrame:view.bounds];
      scrim.wantsLayer = YES;
      scrim.layer.backgroundColor = [NSColor colorWithWhite:0 alpha:0.6].CGColor;
      scrim.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
      [view addSubview:scrim];

      [self addSubview:view];
  }
  return self;
}

@end