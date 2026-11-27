//
//  main.m
//  Paper
//
//  Created by d3ller on 27/11/2026.
//

#import <Cocoa/Cocoa.h>
#import "AppDelegate.h"

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        NSApplication *app = [NSApplication sharedApplication];
        [app setActivationPolicy:NSApplicationActivationPolicyAccessory];
                
        AppDelegate *delegate =  [[AppDelegate alloc] init];
        app.delegate = delegate;
        
        [app run];
    }
    return EXIT_SUCCESS;
}
