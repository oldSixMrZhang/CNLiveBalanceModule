//
//  CNLiveMonthBillController.h
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright (c) 2019 153993236@qq.com. All rights reserved.
//

/**
 * 月账单
 */

#import "CNCommonViewController.h"

@interface CNLiveMonthBillController : CNCommonViewController

/**
 * @abstract      初始化
 * @param         date                    2019年12月
 * @param         startTime        开始时间   每个月第一天的13位时间戳
 * @param         endTime             结束时间  每个月最后一天的13位时间戳
 * @return        instancetype        控制器对象
 */
- (instancetype)initWithDate:(NSString *)date startTime:(NSString *)startTime endTime:(NSString *)endTime;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

@end
