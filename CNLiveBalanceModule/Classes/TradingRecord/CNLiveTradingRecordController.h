//
//  CNLiveTradingRecordController.h
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright (c) 2019 153993236@qq.com. All rights reserved.
//

/**
 * 交易记录    0-普通交易记录    1-查看与此商户的交易记录
 */

#import "CNCommonViewController.h"
typedef enum {
    TradingRecordTypeDefault        = 0, // 普通交易记录
    TradingRecordTypeSpecial             // 查看与此商户的交易记录
} TradingRecordType;

@interface CNLiveTradingRecordController : CNCommonViewController

/**
 * @abstract      初始化
 * @param         type                   type: 0 -> 个人中心交易记录  1 -> 查看与此商户的交易记录
 * @param         ID                        ID: 0 -> 用户id  1 -> 查看与此商户的交易记录 toId
 * @param         date                    2019年12月
 * @param         startTime        开始时间   每个月第一天的13位时间戳
 * @param         endTime             结束时间  每个月最后一天的13位时间戳
 * @return        instancetype         控制器对象
 */
- (instancetype)initWithType:(TradingRecordType)type ID:(NSString *)ID date:(NSString *)date startTime:(NSString *)startTime endTime:(NSString *)endTime;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

@end
