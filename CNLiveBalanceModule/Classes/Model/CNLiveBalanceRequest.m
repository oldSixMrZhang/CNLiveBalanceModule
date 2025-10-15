//
//  CNLiveBalanceRequest.m
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright © 2019 153993236@qq.com. All rights reserved.
//

#import "CNLiveBalanceRequest.h"
#import "MJExtension.h"

#import "CNLiveNetworking.h"
#import "CNLiveEnvironment.h"
#import "CNUserInfoManager.h"
#import "CNLiveTradingRecordModel.h"
#import "CNLiveTradingRecordDetailModel.h"

@implementation CNLiveBalanceRequest
#pragma mark - 数据请求
// 获取余额
+ (void)getBalance:(NSString *)type ID:(NSString *)ID block:(GetBalanceBlock)block{
    NSDictionary *params = @{
        @"appId":AppId,
        @"userId":ID?ID:@"",
        @"type":type?type:@""  //1-私人,2-群组,不传-达人
    };

    [CNLiveNetworking setAllowRequestDefaultArgument:YES];
    [CNLiveNetworking requestNetworkWithMethod:CNLiveRequestMethodPOST URLString:CNGetBalanceUrl Param:params CacheType:CNLiveNetworkCacheTypeNetworkOnly CompletionBlock:^(NSURLSessionTask *requestTask, id responseObject, NSError *error) {
        if (responseObject && [responseObject isKindOfClass:[NSDictionary class]] && responseObject[@"data"] && [responseObject[@"data"] isKindOfClass:[NSDictionary class]]) {
            NSString *errorCode = [NSString stringWithFormat:@"%@", responseObject[@"errorCode"]];
            NSDictionary *data = responseObject[@"data"];
            NSString *balance = data[@"balance"];
            block?block([errorCode isEqualToString:@"0"], balance):@"";
        }else{
            block?block(NO, @"0"):@"";

        }

    }];
}

// 交易记录
+ (void)getTradingRecordListWithType:(NSString *)type ID:(NSString *)ID startTime:(NSString * __nullable)startTime endTime:(NSString * __nullable)endTime block:(GetTradingRecordBlock)block{
    if([type isEqualToString:@"Special"]){
        // 查看与此商户的交易记录
        NSTimeInterval interval = [startTime doubleValue] / 1000.0;
        NSDate *date = [NSDate dateWithTimeIntervalSince1970:interval];
        NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
        [dateFormatter setLocale:[NSLocale currentLocale]];
        [dateFormatter setDateFormat:@"yyyy-MM-dd"];
        NSString *value = [dateFormatter stringFromDate:date];
        NSDictionary *params = @{@"appId":AppId,
                                 @"fromId":CNUserShareModel.uid?CNUserShareModel.uid:@"",
                                 @"toId":ID?ID:@"",
                                 @"time":value?value:@""
                                 };
        [CNLiveNetworking setAllowRequestDefaultArgument:YES];
        [CNLiveNetworking requestNetworkWithMethod:CNLiveRequestMethodPOST URLString:CNViewTransferRecordUrl Param:params CacheType:CNLiveNetworkCacheTypeNetworkOnly CompletionBlock:^(NSURLSessionTask *requestTask, id responseObject, NSError *error) {
            if (responseObject && [responseObject isKindOfClass:[NSDictionary class]] && responseObject[@"data"] && [responseObject[@"data"] isKindOfClass:[NSDictionary class]]) {
                NSString *errorCode = [NSString stringWithFormat:@"%@", responseObject[@"errorCode"]];
                NSDictionary *data = responseObject[@"data"];
                block?block([errorCode isEqualToString:@"0"], data, error):@"";

            }else{
                block?block(NO, nil, error):@"";

            }

        }];
        
    }else{
        // 个人中心交易记录
        NSDictionary *params = @{@"appId":AppId,
                                 @"targetId":ID?ID:@"",
                                 @"type":type?type:@"0",//0全部(默认) 1收入 2支出
                                 @"startTime":startTime?startTime:@"",
                                 @"endTime":endTime?endTime:@"",
                                 @"pageSize":[NSString stringWithFormat:@"%d",INT_MAX],
                                 @"pageNo":[NSString stringWithFormat:@"%d", 1]
                                 };
        [CNLiveNetworking setAllowRequestDefaultArgument:YES];
        [CNLiveNetworking requestNetworkWithMethod:CNLiveRequestMethodPOST URLString:CNGetTradingRecordUrl Param:params CacheType:CNLiveNetworkCacheTypeNetworkOnly CompletionBlock:^(NSURLSessionTask *requestTask, id responseObject, NSError *error) {
            if (responseObject && [responseObject isKindOfClass:[NSDictionary class]] && responseObject[@"data"] && [responseObject[@"data"] isKindOfClass:[NSDictionary class]]) {
                NSString *errorCode = [NSString stringWithFormat:@"%@", responseObject[@"errorCode"]];
                NSDictionary *data = responseObject[@"data"];
                block?block([errorCode isEqualToString:@"0"], data, error):@"";

            }else{
                block?block(NO, nil, error):@"";

            }

        }];
    }
    
    
}

// 群组交易记录
+ (void)getTradingRecordListWithID:(NSString *)ID type:(NSString *)type pageNo:(NSInteger)pageNo pageSize:(NSInteger)pageSize block:(GetTradingRecordBlock)block{
    NSDictionary *params = @{@"appId":AppId,
                             @"targetId":ID?ID:@"",
                             @"startTime":@"",
                             @"endTime":@"",
                             @"type":type?type:@"0",//0全部(默认) 1收入 2支出
                             @"pageSize":[NSString stringWithFormat:@"%ld", (long)pageSize],
                             @"pageNo":[NSString stringWithFormat:@"%ld", (long)pageNo]
                             };
    [CNLiveNetworking setAllowRequestDefaultArgument:YES];
    [CNLiveNetworking requestNetworkWithMethod:CNLiveRequestMethodPOST URLString:CNGetTradingRecordUrl Param:params CacheType:CNLiveNetworkCacheTypeNetworkOnly CompletionBlock:^(NSURLSessionTask *requestTask, id responseObject, NSError *error) {
        if (responseObject && [responseObject isKindOfClass:[NSDictionary class]] && responseObject[@"data"] && [responseObject[@"data"] isKindOfClass:[NSDictionary class]]) {
            NSString *errorCode = [NSString stringWithFormat:@"%@", responseObject[@"errorCode"]];
            NSDictionary *data = responseObject[@"data"];
            block?block([errorCode isEqualToString:@"0"], data, error):@"";

        }else{
            block?block(NO, nil, error):@"";

        }

    }];
    
}

// 交易记录详情
+ (void)getTradingRecordDetailWithModel:(CNLiveTradingRecordListModel *)model block:(GetTradingRecordBlock)block{
    NSDictionary *params = @{@"appId":AppId,
                             @"userId":CNUserShareModel.uid?CNUserShareModel.uid:@"",
                             @"recordId":model.recordId?model.recordId:@"",
                             @"sourceId":model.sourceId?model.sourceId:@"",
                             @"sourceType":model.sourceType?model.sourceType:@""
                             };
    [CNLiveNetworking setAllowRequestDefaultArgument:YES];
    [CNLiveNetworking requestNetworkWithMethod:CNLiveRequestMethodPOST URLString:CNGetRecordSourceMsgUrl Param:params CacheType:CNLiveNetworkCacheTypeNetworkOnly CompletionBlock:^(NSURLSessionTask *requestTask, id responseObject, NSError *error) {
        if (responseObject && [responseObject isKindOfClass:[NSDictionary class]] && responseObject[@"data"] && [responseObject[@"data"] isKindOfClass:[NSDictionary class]]) {
            NSString *errorCode = [NSString stringWithFormat:@"%@", responseObject[@"errorCode"]];
            NSDictionary *data = responseObject[@"data"];
            block?block([errorCode isEqualToString:@"0"], data, error):@"";

        }else{
            block?block(NO, nil, error):@"";

        }

    }];
    
}

+ (NSArray *)getMonthFirstAndLastDayWithDate:(NSDate *)date{
    double interval = 0;
    NSDate *firstDateOut = nil;
    NSDate *lastDateOut = nil;
    NSCalendar *calendar = [NSCalendar currentCalendar];
    BOOL OK = [calendar rangeOfUnit:NSCalendarUnitMonth startDate:&firstDateOut interval:&interval forDate:date];
    if (OK) {
        lastDateOut = [firstDateOut dateByAddingTimeInterval:interval-1];
    }else {
        return @[@"",@""];
    }
    NSString *firstOutString = [NSString stringWithFormat:@"%ld", (long)[firstDateOut timeIntervalSince1970]*1000];
    NSString *lastOutString = [NSString stringWithFormat:@"%ld", (long)[lastDateOut timeIntervalSince1970]*1000];
    return @[firstOutString, lastOutString];
    
}

// 获取验证码
+ (void)getCodeWithTaskId:(NSString *)taskId signatureId:(NSString *)signatureId block:(GetCodeBlock)block{
    NSDictionary *params = @{@"appId":AppId,
                             @"mobile":CNUserShareModel.mobile?CNUserShareModel.mobile:@"",
                             @"content":@"",
                             @"taskId":taskId,
                             @"signatureId":signatureId,
                             };
    [CNLiveNetworking setAllowRequestDefaultArgument:YES];
    [CNLiveNetworking requestNetworkWithMethod:CNLiveRequestMethodPOST URLString:CNSendSMSSetPasswordUrl Param:params CacheType:CNLiveNetworkCacheTypeNetworkOnly CompletionBlock:^(NSURLSessionTask *requestTask, id responseObject, NSError *error) {

        if (responseObject && [responseObject isKindOfClass:[NSDictionary class]] && responseObject[@"data"] && [responseObject[@"data"] isKindOfClass:[NSDictionary class]]) {
            NSString *errorCode = [NSString stringWithFormat:@"%@", responseObject[@"errorCode"]];
            if([errorCode isEqualToString:@"0"]){
                //更改发送显示
                NSMutableAttributedString *string = [[NSMutableAttributedString alloc]initWithString:@"我们已发送 验证码 到您的手机"];
                [string addAttribute:NSFontAttributeName
                                      value:[UIFont fontWithName:@"PingFangSC-Medium" size:17.0]
                                      range:NSMakeRange(6, 3)];
                [string addAttribute:NSForegroundColorAttributeName
                                      value:[UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:1.0]
                                      range:NSMakeRange(6, 3)];
                block?block(YES, string):@"";
                return ;
            }
            
        }
        NSMutableAttributedString *string = [[NSMutableAttributedString alloc]initWithString:@"请重新发送 验证码 到您的手机"];
        [string addAttribute:NSFontAttributeName
                               value:[UIFont fontWithName:@"PingFangSC-Medium" size:17.0]
                               range:NSMakeRange(6, 3)];
        [string addAttribute:NSForegroundColorAttributeName
                               value:[UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:1.0]
                               range:NSMakeRange(6, 3)];
        block?block(NO, string):@"";

    }];
    
}

#pragma mark - 数据处理
+ (NSMutableArray *)handleDataWithModel:(CNLiveTradingRecordDetailModel *)model name:(NSString *)name isAdd:(BOOL)isAdd{
    if ([model.sourceType containsString:@"refill"] || [model.sourceType isEqualToString:@"group_vote"] || [model.sourceType containsString:@"refund"]) {
        // 收入
        return [CNLiveBalanceRequest handleIncomeWithModel:model];
        
    } else if ([model.sourceType containsString:@"order"] || [model.sourceType containsString:@"payment"]) {  //@"jsfy_order" 金色飞鹰
        // 支出
        return [CNLiveBalanceRequest handleExpendWithModel:model name:name isAdd:isAdd];
    }
    return nil;
}
+ (NSMutableArray *)handleIncomeWithModel:(CNLiveTradingRecordDetailModel *)model {
    NSMutableArray *data = [[NSMutableArray alloc] init];
    NSArray *array = @[
                       @{
                           @"title":@"当前状态",
                           @"content":@"已存入余额",
                           @"style":@"0",
                           @"height":@"45",
                           @"lineHeight":@"0"
                           },
                       @{
                           @"title":@"转账说明",
                           @"content":model.desc?model.desc:@"未知",
                           @"style":@"0",
                           @"height":@"45",
                           @"lineHeight":@"0"
                           },
                       @{
                           @"title":@"转账时间",
                           @"content":model.endTime?model.endTime:@"未知",
                           @"style":@"0",
                           @"height":@"45",
                           @"lineHeight":@"0"
                           },
                       @{
                           @"title":@"转账编号",
                           @"content":model.sourceId?model.sourceId:@"未知",
                           @"style":@"0",
                           @"height":@"45",
                           @"lineHeight":@"0"
                           }
                       ];
    for (NSDictionary *dic in array) {
        CNLiveTradingRecordDetailModel *model = [CNLiveTradingRecordDetailModel mj_objectWithKeyValues:dic];
        [data addObject:model];
    }
    return data;
}

+ (NSMutableArray *)handleExpendWithModel:(CNLiveTradingRecordDetailModel *)model name:(NSString *)name isAdd:(BOOL)isAdd {
    NSMutableArray *data = [[NSMutableArray alloc] init];
    NSMutableArray *array = [@[
                       @{
                           @"title":@"当前状态",
                           @"content":model.state,
                           @"style":@"0",
                           @"height":@"45",
                           @"lineHeight":@"0"
                           },
                       @{
                           @"title":@"商品",
                           @"content":model.desc?model.desc:@"未知",
                           @"style":@"0",
                           @"height":@"45",
                           @"lineHeight":@"0"
                           },
                       @{
                           @"title":@"商户全称",
                           @"content":name?name:@"未知",
                           @"style":@"0",
                           @"height":@"45",
                           @"lineHeight":@"0"
                           },
                       @{
                           @"title":@"支付时间",
                           @"content":model.endTime?model.endTime:@"未知",
                           @"style":@"0",
                           @"height":@"45",
                           @"lineHeight":@"0"
                           },
                       @{
                           @"title":@"支付方式",
                           @"content":model.payMethod,
                           @"style":@"0",
                           @"height":@"45",
                           @"lineHeight":@"0"
                           },
                       @{
                           @"title":@"交易单号",
                           @"content":model.sourceId?model.sourceId:@"未知",
                           @"style":@"0",
                           @"height":@"45",
                           @"lineHeight":@"0"
                           }
                       ] mutableCopy];
    
    if(isAdd){
        NSDictionary *dic = @{
                            @"title":@"查看与此商户的交易记录",
                            @"content":@"",
                            @"style":@"1",
                            @"height":@"55",
                            @"lineHeight":@"10"
                            };
        [array addObject:dic];
    }
    if (model.remark&&![model.remark isEqualToString:@""]) {
        NSDictionary *dic = @{
                              @"title":@"备注",
                              @"content":model.remark?model.remark:@"",
                              @"style":@"0",
                              @"height":@"45",
                              @"lineHeight":@"0"
                              };
        [array insertObject:dic atIndex:array.count-1];
    }
    
    for (NSDictionary *dic in array) {
        CNLiveTradingRecordDetailModel *model = [CNLiveTradingRecordDetailModel mj_objectWithKeyValues:dic];
        [data addObject:model];
    }
    return data;
}

@end
