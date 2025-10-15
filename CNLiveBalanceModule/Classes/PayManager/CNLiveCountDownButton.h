//
//  XWCountDownButton.h
//  CNLiveLoginModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright (c) 2019 153993236@qq.com. All rights reserved.
//

/**
 * 倒计时按钮
 */
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class CNLiveCountDownButton;

@protocol CNLiveCountDownButtonDataSource <NSObject>
// 设置起始倒计时秒数
- (NSInteger)startCountDownNumOfCountDownButton:(CNLiveCountDownButton *)button;

@end

@protocol CNLiveCountDownButtonDelegate <NSObject>
// 倒计时按钮点击时回调
- (void)countDownButtonDidClick:(CNLiveCountDownButton *)button;
// 倒计时进行中的回调
- (void)countDownButtonDidCountDown:(CNLiveCountDownButton *)button countDownNum:(NSInteger)countDownNum;
// 倒计时结束时的回调
- (void)countDownButtonDidEndCountDown:(CNLiveCountDownButton *)button;

@end

@interface CNLiveCountDownButton : UIButton

@property (nonatomic, weak) id <CNLiveCountDownButtonDataSource> dataSource;
@property (nonatomic, weak) id <CNLiveCountDownButtonDelegate> delegate;

/** 开始倒计时 */
- (void)startCountDown;
/** 释放timer */
- (void)releaseTimer;

@end

NS_ASSUME_NONNULL_END
