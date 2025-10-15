//
//  CNLiveTradingRecordDetailModel.h
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright © 2019 153993236@qq.com. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface CNLiveTradingRecordDetailModel : NSObject
@property (nonatomic, copy) NSString *bankName;
@property (nonatomic, copy) NSString *desc;
@property (nonatomic, copy) NSString *endTime;
@property (nonatomic, copy) NSString *payType;
@property (nonatomic, copy) NSString *recordId;

@property (nonatomic, copy) NSString *remark;
@property (nonatomic, copy) NSString *sourceId;
@property (nonatomic, copy) NSString *sourceType;
@property (nonatomic, copy) NSString *startTime;
@property (nonatomic, copy) NSString *type;

// 支付方式
@property (nonatomic, copy) NSString *payMethod;
// 订单状态
@property (nonatomic, copy) NSString *state;


// 订单详情
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *content;
@property (nonatomic, copy) NSString *style;
@property (nonatomic, assign) CGFloat height;
@property (nonatomic, assign) CGFloat lineHeight;

/*
 bankName = "";
 desc = "\U60a8\U5728 \U98df\U8272\U5929\U9999 \U8d2d\U4e70\U4e86 \U5546\U54c1";
 endTime = "2019-12-10 18:02:00";
 payType = wjj;
 recordId = "transaction:9a3f8c53c2ed4a329eb862de1ea94d58";
 
 remark = "";
 sourceId = 8650bd6232fb405b829af0a144207a95;
 sourceType = order;
 startTime = "";
 type = 2;
 
 
 */

@end

NS_ASSUME_NONNULL_END
