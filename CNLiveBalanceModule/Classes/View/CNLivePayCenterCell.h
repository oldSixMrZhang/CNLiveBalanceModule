//
//  CNLiveBalanceCell.h
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright © 2019 153993236@qq.com. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class CNLiveBalanceModel;
static NSString * const kCNLivePayCenterCell = @"CNLivePayCenterCell";

@interface CNLivePayCenterCell : UITableViewCell

@property (nonatomic, strong) CNLiveBalanceModel *model;

@end

NS_ASSUME_NONNULL_END
