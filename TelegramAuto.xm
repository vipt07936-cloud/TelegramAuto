
#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>

static BOOL didOpenTelegram = NO;
static id launchObserver = nil;

__attribute__((constructor))
static void TelegramAutoInit(void) {
    @autoreleasepool {
        NSNotificationCenter *center =
            [NSNotificationCenter defaultCenter];

        launchObserver =
        [center addObserverForName:
            UIApplicationDidFinishLaunchingNotification
            object:nil
            queue:[NSOperationQueue mainQueue]
            usingBlock:^(NSNotification *notification) {

                if (didOpenTelegram) return;

                didOpenTelegram = YES;

                [center removeObserver:launchObserver];
                launchObserver = nil;

                NSURL *url = [NSURL URLWithString:
                    @"https://t.me/crackipavip"];

                if (url) {
                    [[UIApplication sharedApplication]
                        openURL:url
                        options:@{}
                        completionHandler:nil];
                }
            }];
    }
}
