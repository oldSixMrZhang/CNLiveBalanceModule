//
//  CNLiveBalanceModel.m
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright © 2019 153993236@qq.com. All rights reserved.
//

#import "CNLiveTradingRecordModel.h"

@implementation CNLiveTradingRecordModel
+ (NSDictionary *)mj_objectClassInArray{
    return @{@"list" : @"CNLiveTradingRecordListModel", @"transferRecordList":@"CNLiveTradingRecordListModel"};
}

@end

@implementation CNLiveTradingRecordListModel
- (NSString *)payImage{
    if ([self.payType isEqualToString:@"ali"]) {
        return @"record_ali_pay";
   
    } else if ([self.payType isEqualToString:@"wechat"]) {
        return @"record_wchat_pay";

    } else if ([self.payType isEqualToString:@"wjj"]) {
        return @"record_wjj_pay";

    } else if ([self.payType isEqualToString:@"union"]) {
        return @"record_union_pay";
    }
    return @"";
    
}
@end

@implementation CNLiveTradingRecordIconBeanModel

@end
