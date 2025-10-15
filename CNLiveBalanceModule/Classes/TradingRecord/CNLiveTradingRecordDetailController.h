//
//  CNLiveTradingRecordDetailController.h
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright (c) 2019 153993236@qq.com. All rights reserved.
//

/**
 * 交易记录详情
 */

#import "CNCommonViewController.h"
@class CNLiveTradingRecordListModel;
typedef enum {
    TradingRecordDetailTypeDefault        = 0, // 普通交易记录
    TradingRecordDetailTypeSpecial             // 查看与此商户的交易记录
} TradingRecordDetailType;

@interface CNLiveTradingRecordDetailController : CNCommonViewController

/**
 * @abstract      初始化
 * @param         type                  TradingRecordDetailType
 * @param         model                 CNLiveTradingRecordListModel对象
 * @param         date                    2019年12月
 * @param         startTime        开始时间   每个月第一天的13位时间戳
 * @param         endTime             结束时间  每个月最后一天的13位时间戳
 * @return        instancetype         控制器对象
 */
- (instancetype)initWithType:(TradingRecordDetailType)type model:(CNLiveTradingRecordListModel *)model date:(NSString *)date startTime:(NSString *)startTime endTime:(NSString *)endTime;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

@end
