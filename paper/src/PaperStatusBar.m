#import "PaperStatusBar.h"
#import "PaperApp.h"
#import <AppKit/AppKit.h>

@interface PaperStatusBar ()
@property(nonatomic, strong) NSStatusItem *statusItem;
@end

@implementation PaperStatusBar
- (instancetype)initWithDelegate:(id<PaperStatusBarDelegate>)delegate {
  self = [super init];
  if (self) {
    _delegate = delegate;
    [self createStatusBar];
  }
  return self;
}

- (void)createStatusBar {
  NSString *appName = [PaperApp appName];

  NSStatusBar *statusBar = [NSStatusBar systemStatusBar];
  self.statusItem = [statusBar statusItemWithLength:NSVariableStatusItemLength];

  NSImage *icon = [NSImage imageNamed:@"MenuBarIcon"];
  icon.accessibilityDescription =
      [NSString stringWithFormat:@"%@ icon", appName];
  icon.template = YES;
  self.statusItem.button.image = icon;

  NSMenu *menu = [[NSMenu alloc] init];
  NSMenuItem *historyItem = [menu addItemWithTitle:@"Clipboard history"
                                            action:@selector(historyClicked)
                                     keyEquivalent:@"h"];
  historyItem.target = self;

  NSMenuItem *settingsItem = [menu addItemWithTitle:@"Settings" action:@selector(settingsClicked) keyEquivalent:@","];
  settingsItem.target = self;

  [menu addItem:[NSMenuItem separatorItem]];
  NSMenuItem *supportItem =
      [menu addItemWithTitle:[NSString stringWithFormat:@"Support %@", appName]
                      action:@selector(openSupportURL)
               keyEquivalent:@""];
  supportItem.target = self;
  NSMenuItem *versionItem =
      [menu addItemWithTitle:[NSString stringWithFormat:@"%@ v%@", appName,
                                                        [PaperApp appVersion]]
                      action:NULL
               keyEquivalent:@""];
  [menu addItem:[NSMenuItem separatorItem]];
  versionItem.enabled = false;
  [menu addItemWithTitle:[NSString stringWithFormat:@"Leave %@", appName]
                  action:@selector(terminate:)
           keyEquivalent:@"q"];

  self.statusItem.menu = menu;
}

- (void)historyClicked {
  [self.delegate statusBarRequestHistory];
}

- (void)openSupportURL {
  NSURL *url = [NSURL URLWithString:@"https://ko-fi.com/d3ller"];
  [[NSWorkspace sharedWorkspace] openURL:url];
}

- (void)settingsClicked {
  [self.delegate statusBarRequestSettings];
}

@end
