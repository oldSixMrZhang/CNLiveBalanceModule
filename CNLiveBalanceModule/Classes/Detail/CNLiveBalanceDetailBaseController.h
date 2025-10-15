//
//  CNLiveBalanceDetailBaseController.h
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright (c) 2019 153993236@qq.com. All rights reserved.
//

/**
 * 明细子类
 */

#import <UIKit/UIKit.h>
#import "CNCommonViewController.h"
#import "JXCategoryListContainerView.h"

NS_ASSUME_NONNULL_BEGIN

@interface CNLiveBalanceDetailBaseController : CNCommonViewController <JXCategoryListContentViewDelegate>
// 群组ID
@property (nonatomic, copy) NSString *ID;

// 0全部 1收入 2支出
@property (nonatomic, assign) NSInteger type;

@end

NS_ASSUME_NONNULL_END
