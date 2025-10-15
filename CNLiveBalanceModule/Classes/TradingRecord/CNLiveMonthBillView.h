//
//  CNLiveMonthBillView.m
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright (c) 2019 153993236@qq.com. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class CNLiveMonthBillView;

@protocol CNLiveMonthBillViewDelegate <NSObject>
- (void)monthBillView:(CNLiveMonthBillView *)view startTime:(NSString *)startTime endTime:(NSString *)endTime;
- (void)switchType:(NSString *)type;

@end

@interface CNLiveMonthBillView : UIView
@property (nonatomic, weak) id<CNLiveMonthBillViewDelegate> delegate;
@property (nonatomic, copy) NSString *date;
@property (nonatomic, assign) BOOL interactionEnabled;

@end

NS_ASSUME_NONNULL_END
