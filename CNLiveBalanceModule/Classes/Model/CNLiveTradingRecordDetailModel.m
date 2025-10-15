//
//  CNLiveTradingRecordDetailModel.m
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright © 2019 153993236@qq.com. All rights reserved.
//

#import "CNLiveTradingRecordDetailModel.h"

@implementation CNLiveTradingRecordDetailModel

- (NSString *)payMethod{
    NSString *payType = @"未知";
    if ([self.payType isEqualToString:@"ali"]) {
        payType = @"支付宝";
    } else if ([self.payType isEqualToString:@"wechat"]) {
        payType = @"微信";
    } else if ([self.payType isEqualToString:@"wjj"]) {
        payType = @"零钱";
    }else if ([self.payType isEqualToString:@"union"]) {
        payType = @"银行卡";
    }
    return payType;
}

- (NSString *)state{
    NSString *state = @"未知";
    if ([self.type isEqualToString:@"1"]) {
        state = @"未完成";
      
    } else if ([self.type isEqualToString:@"2"] || [self.type isEqualToString:@"3"]) {
        state = @"已完成";
      
    } else if ([self.type isEqualToString:@"4"]) {
        state = @"失败";
    }
        
    return state;
}
@end


