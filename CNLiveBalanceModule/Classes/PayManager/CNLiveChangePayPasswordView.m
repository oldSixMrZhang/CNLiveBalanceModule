//
//  CNLiveChangePayPasswordView.m
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright © 2019 153993236@qq.com. All rights reserved.
//

#import "CNLiveChangePayPasswordView.h"
#import "QMUIKit.h"
#import <Masonry/Masonry.h>
#import "CNLiveCategory.h"
#import "CNLiveBaseKit.h"
#import "CNUserInfoManager.h"
#import "CNLiveNetworking.h"
#import "CNLiveEnvironment.h"
#import "CNLiveBalanceRequest.h"

#import "CNLiveCountDownButton.h"

@interface CNLiveChangePayPasswordView ()<CNLiveCountDownButtonDataSource, CNLiveCountDownButtonDelegate>
@property (nonatomic, strong) UILabel *tips;
@property (nonatomic, strong) UILabel *tel;
@property (nonatomic, strong) CNLiveCountDownButton *code;
@property (nonatomic, strong) UIView *line;

@property (nonatomic, assign) CNLiveChangePayPasswordType type;

@end

@implementation CNLiveChangePayPasswordView
static const NSInteger timeValue = 1.5;
static const NSInteger margin = 10;
static const CGFloat height = 50;

- (instancetype)initWithFrame:(CGRect)frame type:(CNLiveChangePayPasswordType)type{
    if(self = [super initWithFrame:frame]){
        self.type = type;
        [self createSubViews];
    }
    return self;
}

- (void)dealloc{
    [_code releaseTimer];
}
- (void)createSubViews {
    [self addSubview:self.tips];
    [self addSubview:self.tel];
    if (self.type == CNLiveChangePayPasswordTypeNote) {
         [self addSubview:self.code];
     }
    [self addSubview:self.line];

    [_tips mas_updateConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.mas_left).with.offset(margin);
        make.right.equalTo(self.mas_right).with.offset(-margin);
        make.top.equalTo(self.mas_top).with.offset(margin);
        make.height.offset(height);

    }];
    [_tel mas_updateConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.tips.mas_left);
        make.right.equalTo(self.tips.mas_right);
        make.top.equalTo(self.tips.mas_bottom).with.offset(0);
        make.height.offset(height);

    }];
    [_code mas_updateConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.mas_centerX);
        make.top.equalTo(self.tel.mas_bottom).with.offset(0);
        make.width.offset(120);
        make.height.offset(height);

    }];
    [_line mas_updateConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.mas_left);
        make.right.equalTo(self.mas_right);
        make.bottom.equalTo(self.mas_bottom);
        make.height.offset(0.5);
    }];
}

/*
 // Only override drawRect: if you perform custom drawing.
 // An empty implementation adversely affects performance during animation.
 - (void)drawRect:(CGRect)rect {
 // Drawing code
 }
 */

#pragma mark - 懒加载
- (UILabel *)tips{
    if (!_tips) {
        _tips = [[UILabel alloc] init];
        [_tips setFont:UIFontCNMake(12.0)];
        _tips.textColor = [UIColor blackColor];
        _tips.textAlignment = NSTextAlignmentCenter;
        _tips.font = [UIFont fontWithName:@"PingFangSC-Regular" size:17.0f];
        _tips.textColor = RGB(119, 119, 119);
        
        if (self.type == CNLiveChangePayPasswordTypeNote) {
             NSMutableAttributedString *AttributedStr = [[NSMutableAttributedString alloc]initWithString:@"请发送 验证码 到您的手机"];
            [AttributedStr addAttribute:NSFontAttributeName
                                            value:[UIFont fontWithName:@"PingFangSC-Medium" size:17.0]
                                            range:NSMakeRange(4, 3)];
            [AttributedStr addAttribute:NSForegroundColorAttributeName
                                            value:KBlack51Color
                                            range:NSMakeRange(4, 3)];
            _tips.attributedText = AttributedStr;
            
        } else {
            _tips.text = @"设置输入支付密码";
        }

    }
    return _tips;
}

- (UILabel *)tel{
    if (!_tel) {
        _tel = [[UILabel alloc] init];
        [_tel setFont:UIFontCNMake(15.0)];
        _tel.textColor = [UIColor blackColor];
        _tel.textAlignment = NSTextAlignmentCenter;
        
        if (self.type == CNLiveChangePayPasswordTypeNote) {
            _tel.font = [UIFont fontWithName:@"PingFangHK-Medium" size:23.0f];
            NSMutableString *phone = nil;
            if (!CNUserShareModel.mobile||[CNUserShareModel.mobile isEqualToString:@""]) {
                phone = [[NSMutableString alloc] initWithString:@"未绑定手机号"];
            } else if (CNUserShareModel.mobile.length != 11) {
                phone = [[NSMutableString alloc] initWithString:@"无效手机号"];
            } else {
                phone = [[NSMutableString alloc] initWithString:CNUserShareModel.mobile];
                [phone replaceCharactersInRange:NSMakeRange(3, 4) withString:@"****"];
            }
            _tel.text = phone;
            
        } else if (self.type == CNLiveChangePayPasswordTypeSetting) {
            _tel.font = [UIFont fontWithName:@"PingFangHK-Medium" size:17.0f];
            _tel.text = @"设置6位支付密码，用于支付验证";
            
        } else if (self.type == CNLiveChangePayPasswordTypeConfirm) {
            _tel.font = [UIFont fontWithName:@"PingFangHK-Medium" size:17.0f];
            _tel.text = @"请再次输入密码以确认";
        }
    }
    return _tel;
}

- (CNLiveCountDownButton *)code {
    if (!_code) {
        _code = [CNLiveCountDownButton buttonWithType:UIButtonTypeCustom];
        _code.adjustsImageWhenHighlighted = NO;
        [_code setTitle:@"发送短信" forState:UIControlStateNormal];
        [_code setTitleColor:RGB(0, 201, 0) forState:UIControlStateNormal];
        _code.titleLabel.font = [UIFont fontWithName:@"PingFangHK-Regular" size:14.0f];
        _code.dataSource = self;
        _code.delegate = self;
    }
    return _code;
}

- (UIView *)line {
    if (!_line) {
        _line = [[UIView alloc] initWithFrame:CGRectMake(0, 0, self.bounds.size.width, self.bounds.size.height)];
        _line.backgroundColor = RGB(229, 229, 229);
    }
    return _line;
}

#pragma mark - CNLiveCountdownButton DataSource
// 设置倒计时总秒数
- (NSInteger)startCountDownNumOfCountDownButton:(CNLiveCountDownButton *)countdownButton {
    return 60;
}

#pragma mark - CNLiveCountdownButton Delegate
// 倒计时按钮点击
- (void)countDownButtonDidClick:(CNLiveCountDownButton *)button {
    // 按钮点击后将enabled设置为NO
    self.code.userInteractionEnabled = NO;
    __weak typeof(self) weakSelf = self;
    [CNLiveBalanceRequest getCodeWithTaskId:@"003_02" signatureId:@"0" block:^(BOOL isSuccess, NSMutableAttributedString * _Nonnull string) {
        weakSelf.code.userInteractionEnabled = YES;
        if(isSuccess){
            [weakSelf.code startCountDown];
        }
        [QMUITips showSucceed:isSuccess?@"发送成功":@"发送失败" inView:[UIApplication sharedApplication].delegate.window hideAfterDelay:timeValue];
        weakSelf.tips.attributedText = string;
    }];

}

// 倒计时进行中
- (void)countDownButtonDidCountDown:(CNLiveCountDownButton *)button countDownNum:(NSInteger)countDownNum {
    NSString *title = [NSString stringWithFormat:@"%ld秒后重新发送", countDownNum];
    [button setTitle:title forState:UIControlStateNormal];
    
}

// 倒计时结束
- (void)countDownButtonDidEndCountDown:(CNLiveCountDownButton *)button {
    [button setTitle:@"发送短信" forState:UIControlStateNormal];
    [self.code releaseTimer];
}

@end
