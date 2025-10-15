//
//  CNLiveBalanceRequest.h
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright © 2019 153993236@qq.com. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class CNLiveTradingRecordListModel;
@class CNLiveTradingRecordDetailModel;

typedef void(^GetBalanceBlock)(BOOL isSuccess, NSString *number);
typedef void(^GetTradingRecordBlock)(BOOL isSuccess, NSDictionary * __nullable data, NSError *error);
typedef void(^GetCodeBlock)(BOOL isSuccess, NSMutableAttributedString *string);

@interface CNLiveBalanceRequest : NSObject
#pragma mark - 数据请求
// 获取余额
+ (void)getBalance:(NSString *)type ID:(NSString *)ID block:(GetBalanceBlock)block;

// 个人中心交易记录
+ (void)getTradingRecordListWithType:(NSString *)type ID:(NSString *)ID startTime:(NSString * __nullable)startTime endTime:(NSString * __nullable)endTime block:(GetTradingRecordBlock)block;

// 群组交易记录
+ (void)getTradingRecordListWithID:(NSString *)ID type:(NSString *)type pageNo:(NSInteger)pageNo pageSize:(NSInteger)pageSize block:(GetTradingRecordBlock)block;

// 交易记录详情
+ (void)getTradingRecordDetailWithModel:(CNLiveTradingRecordListModel *)model block:(GetTradingRecordBlock)block;

// 修改密码->获取验证码
+ (void)getCodeWithTaskId:(NSString *)taskId signatureId:(NSString *)signatureId block:(GetCodeBlock)block;

#pragma mark - 数据处理
// 处理时间
+ (NSArray *)getMonthFirstAndLastDayWithDate:(NSDate *)date;

+ (NSMutableArray *)handleDataWithModel:(CNLiveTradingRecordDetailModel *)model name:(NSString *)name isAdd:(BOOL)isAdd;
+ (NSMutableArray *)handleIncomeWithModel:(CNLiveTradingRecordDetailModel *)model;
+ (NSMutableArray *)handleExpendWithModel:(CNLiveTradingRecordDetailModel *)model name:(NSString *)name isAdd:(BOOL)isAdd;


@end

NS_ASSUME_NONNULL_END
