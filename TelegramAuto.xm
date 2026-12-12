
#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>

static BOOL didOpenTelegram = NO;

static void OpenTelegramOnce(void) {
    if (didOpenTelegram) return;

    didOpenTelegram = YES;

    NSURL *url = [NSURL URLWithString:
        @"https://t.me/crackipavip"];

    if (!url) return;

    [[UIApplication sharedApplication]
        openURL:url
        options:@{}
        completionHandler:nil];
}

__attribute__((constructor))
static void TelegramAutoInit(void) {
    @autoreleasepool {
        [[NSNotificationCenter defaultCenter]
            addObserverForName:
                UIApplicationDidFinishLaunchingNotification
            object:nil
            queue:[NSOperationQueue mainQueue]
            usingBlock:^(NSNotification *notification) {
                OpenTelegramOnce();
            }];
    }
}
