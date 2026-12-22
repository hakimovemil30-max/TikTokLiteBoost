#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>

%hook UIView
+ (void)animateWithDuration:(NSTimeInterval)duration delay:(NSTimeInterval)delay options:(UIViewAnimationOptions)options animations:(void (^)(void))animations completion:(void (^)(BOOL))completion {
    NSTimeInterval fastDuration = (duration > 0.15 && duration < 0.6) ? (duration * 0.7) : duration;
    %orig(fastDuration, delay, options, animations, completion);
}
%end

%hook BDTracker
- (void)trackEvent:(id)event params:(id)params {
    return;
}
+ (void)eventV3:(id)event params:(id)params {
    return;
}
%end

%hook AWEFeedPreloadManager
- (void)preloadNextVideos:(id)videos {
    return;
}
- (NSInteger)maxPreloadCount {
    return 1;
}
%end

%hook TTVideoEnginePreload
+ (void)addTask:(id)task {
    return;
}
%end

%hook UIApplication
- (void)_performMemoryWarning {
    %orig;
    [[NSURLCache sharedURLCache] removeAllCachedResponses];
}
%end
