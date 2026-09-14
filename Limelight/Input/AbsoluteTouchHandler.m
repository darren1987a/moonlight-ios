//
//  AbsoluteTouchHandler.m
//  Moonlight
//
//  Created by Cameron Gutman on 11/1/20.
//  Copyright © 2020 Moonlight Game Streaming Project. All rights reserved.
//

#import "AbsoluteTouchHandler.h"

#include <Limelight.h>

@implementation AbsoluteTouchHandler {
    StreamView* view;
}

- (id)initWithView:(StreamView*)view {
    self = [self init];
    self->view = view;
    return self;
}

- (void)touchesBegan:(NSSet *)touches withEvent:(UIEvent *)event {
    // Ignore touch down events with more than one finger (multi-finger touches
    // are reserved for scroll/zoom on the enclosing UIScrollView)
    if ([[event allTouches] count] > 1) {
        return;
    }

    UITouch* touch = [touches anyObject];
    [view updateCursorLocation:[touch locationInView:view] isMouse:NO];
}

- (void)touchesMoved:(NSSet *)touches withEvent:(UIEvent *)event {
    // Ignore touch move events with more than one finger
    if ([[event allTouches] count] > 1) {
        return;
    }

    UITouch* touch = [touches anyObject];
    [view updateCursorLocation:[touch locationInView:view] isMouse:NO];
}

- (void)touchesEnded:(NSSet *)touches withEvent:(UIEvent *)event {
    // Clicking is handled by the dedicated on-screen mouse buttons in absolute
    // touch mode, so lifting a finger here doesn't send any mouse events.
}

- (void)touchesCancelled:(NSSet *)touches withEvent:(UIEvent *)event {
    // Treat this as a normal touchesEnded event
    [self touchesEnded:touches withEvent:event];
}

@end
