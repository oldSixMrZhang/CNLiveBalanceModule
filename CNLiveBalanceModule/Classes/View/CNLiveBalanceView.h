//
//  CNLiveBalanceView.m
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright (c) 2019 153993236@qq.com. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class CNLiveBalanceView;

@protocol CNLiveBalanceViewDelegate <NSObject>

@end

@interface CNLiveBalanceView : UIView
@property (nonatomic, weak) id<CNLiveBalanceViewDelegate> delegate;
@property (nonatomic, copy) NSString *number;

@end

NS_ASSUME_NONNULL_END
