//
//  CNLiveChangePayPasswordView.m
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright (c) 2019 153993236@qq.com. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
typedef enum {
    CNLiveChangePayPasswordTypeSetting = 0,                //设置密码
    CNLiveChangePayPasswordTypeNote,                       //修改密码短信
    CNLiveChangePayPasswordTypeConfirm                     //再次确认密码
} CNLiveChangePayPasswordType;

@class CNLiveChangePayPasswordView;

@protocol CNLiveChangePayPasswordViewDelegate <NSObject>

@end

@interface CNLiveChangePayPasswordView : UIView
@property (nonatomic, weak) id<CNLiveChangePayPasswordViewDelegate> delegate;
- (instancetype)initWithFrame:(CGRect)frame type:(CNLiveChangePayPasswordType)type;

@end

NS_ASSUME_NONNULL_END
