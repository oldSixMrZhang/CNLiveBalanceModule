//
//  CNLiveBalanceController.h
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright (c) 2019 153993236@qq.com. All rights reserved.
//

/**
 * 余额    1-中国网家家补贴余额     2-群组余额
 */

#import <UIKit/UIKit.h>
#import "CNCommonViewController.h"

NS_ASSUME_NONNULL_BEGIN

@interface CNLiveBalanceController : CNCommonViewController

/**
 * @abstract      初始化
 * @param         type                   type: 1-个人中心  2-特色群组
 * @param         ID                       ID: 用户id-个人中心  群组id-特色群组
 * @return        instancetype         控制器对象
 */
- (instancetype)initWithType:(NSString *)type ID:(NSString *)ID;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

@end

NS_ASSUME_NONNULL_END
