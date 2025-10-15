//
//  CNLiveTradingRecordDetailCell.h
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright © 2019 153993236@qq.com. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class CNLiveTradingRecordDetailModel;
static NSString * const kCNLiveTradingRecordDetailCell = @"CNLiveTradingRecordDetailCell";

@interface CNLiveTradingRecordDetailCell : UITableViewCell

@property (nonatomic, strong) CNLiveTradingRecordDetailModel *model;

@end

NS_ASSUME_NONNULL_END
