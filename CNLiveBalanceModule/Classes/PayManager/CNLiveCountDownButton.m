//
//  CNLiveCountDownButton.m
//  CNLiveLoginModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright (c) 2019 153993236@qq.com. All rights reserved.
//

#import "CNLiveCountDownButton.h"
@interface CNLiveCountDownButton()
@property (nonatomic, strong) NSTimer *timer;

@end

@implementation CNLiveCountDownButton{
    // 剩余倒计时
    NSInteger _countDownNum;
}

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self addTarget:self action:@selector(onClick) forControlEvents:UIControlEventTouchUpInside];
    }
    return self;
}

// 按钮点击
- (void)onClick {
    if ([self.dataSource respondsToSelector:@selector(startCountDownNumOfCountDownButton:)]) {
        _countDownNum = [self.dataSource startCountDownNumOfCountDownButton:self];
    }
    if ([self.delegate respondsToSelector:@selector(countDownButtonDidClick:)]) {
        [self.delegate countDownButtonDidClick:self];
    }
}

// 开始倒计时
- (void)startCountDown {
    if (self.timer) {
        [self releaseTimer];
    }
    
    self.timer = [NSTimer scheduledTimerWithTimeInterval:1 target:self selector:@selector(refreshButton) userInfo:nil repeats:YES];
    [[NSRunLoop currentRunLoop] addTimer:self.timer forMode:NSRunLoopCommonModes];
}

// 刷新按钮
- (void)refreshButton {
    _countDownNum --;
    
    if ([self.delegate respondsToSelector:@selector(countDownButtonDidCountDown:countDownNum:)]) {
        [self.delegate countDownButtonDidCountDown:self countDownNum:_countDownNum];
    }
    
    if (_countDownNum == 0) {
        [self releaseTimer];
        if ([self.delegate respondsToSelector:@selector(countDownButtonDidEndCountDown:)]) {
            [self.delegate countDownButtonDidEndCountDown:self];
        }
    }
}

- (void)releaseTimer {
    if (self.timer) {
        [self.timer invalidate];
        self.timer = nil;
    }
}

- (void)dealloc {
    NSLog(@"倒计时按钮已释放");
}

@end
