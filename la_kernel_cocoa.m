/*
 * Cocoa implementation of LaGUI kernel.
 */

#include "la_kernel.h"

#ifdef __APPLE__

#import <Cocoa/Cocoa.h>
#import <OpenGL/gl.h>

@interface LaGUIApplicationDelegate : NSObject <NSApplicationDelegate>
@end

@interface LaGUIWindowDelegate : NSObject <NSWindowDelegate>
@end

@interface LaGUIView : NSView
{
    NSOpenGLContext* _openGLContext;
}

- (id)initWithFrame:(NSRect)frame;
- (void)drawRect:(NSRect)dirtyRect;

@end

@implementation LaGUIApplicationDelegate

- (void)applicationDidFinishLaunching:(NSNotification *)aNotification
{
    // TODO: Handle application launch.
}

- (NSApplicationTerminateReply)applicationShouldTerminate:(NSApplication *)sender
{
    // TODO: Handle application termination.
    return NSTerminateNow;
}

@end

@implementation LaGUIWindowDelegate

- (void)windowWillClose:(NSNotification *)notification
{
    // TODO: Handle window closing.
}

@end

@implementation LaGUIView

- (id)initWithFrame:(NSRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        NSOpenGLPixelFormatAttribute attrs[] = {
            NSOpenGLPFAOpenGLProfile, NSOpenGLProfileVersion3_2_Core,
            NSOpenGLPFAColorSize, 24,
            NSOpenGLPFAAlphaSize, 8,
            NSOpenGLPFADepthSize, 24,
            NSOpenGLPFADoubleBuffer,
            0
        };

        NSOpenGLPixelFormat* pf = [[NSOpenGLPixelFormat alloc] initWithAttributes:attrs];
        if (pf) {
            _openGLContext = [[NSOpenGLContext alloc] initWithFormat:pf shareContext:nil];
            if (_openGLContext) {
                [_openGLContext setView:self];
            }
        }
    }
    return self;
}

- (void)drawRect:(NSRect)dirtyRect
{
    // TODO: Implement drawing.
    glClearColor(0.2, 0.2, 0.3, 1.0);
    glClear(GL_COLOR_BUFFER_BIT);
    glFlush();
}

@end

SYSWINDOW la_CreateWindowMac(int x, int y, int w, int h, char* title, int SyncToVBlank, SYSGLCONTEXT* r_glc)
{
    NSRect frame = NSMakeRect(x, y, w, h);
    NSWindow* window = [[NSWindow alloc] initWithContentRect:frame
                                                   styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable | NSWindowStyleMaskResizable
                                                     backing:NSBackingStoreBuffered
                                                       defer:NO];

    [window setTitle:[NSString stringWithUTF8String:title]];
    [window setDelegate:[[LaGUIWindowDelegate alloc] init]];

    LaGUIView* view = [[LaGUIView alloc] initWithFrame:frame];
    [window setContentView:view];

    [window makeKeyAndOrderFront:nil];

    *r_glc = [view openGLContext];

    return (SYSWINDOW)window;
}

void la_DestroySystemWindowMac(laWindow* w)
{
    NSWindow* window = (NSWindow*)w->win;
    [window close];
}

void la_InitPlatform()
{
    [NSApplication sharedApplication];
    [NSApp setDelegate:[[LaGUIApplicationDelegate alloc] init]];
    [NSApp run];
}

#endif