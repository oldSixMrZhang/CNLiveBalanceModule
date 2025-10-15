//
//  CNLiveTradingRecordView.m
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright (c) 2019 153993236@qq.com. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class CNLiveTradingRecordView;
@class CNLiveTradingRecordModel;

@protocol CNLiveTradingRecordViewDelegate <NSObject>
- (void)tradingRecordView:(CNLiveTradingRecordView *)view date:(NSString *)date startTime:(NSString *)startTime endTime:(NSString *)endTime;

- (void)pushToMonthBillController;

@end

@interface CNLiveTradingRecordView : UIView
@property (nonatomic, weak) id<CNLiveTradingRecordViewDelegate> delegate;
@property (nonatomic, strong) CNLiveTradingRecordModel *model;
@property (nonatomic, assign) BOOL isShow;
@property (nonatomic, copy) NSString *date;

@end

NS_ASSUME_NONNULL_END
