//
//  CNLiveTradingRecordModel.h
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright © 2019 153993236@qq.com. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface CNLiveTradingRecordIconBeanModel : NSObject
@property (nonatomic, copy) NSString *image;
@property (nonatomic, copy) NSString *nickName;
@property (nonatomic, copy) NSString *userId;

@end

@interface CNLiveTradingRecordListModel : NSObject
@property (nonatomic, copy) NSString *disburseRecord; //支出
@property (nonatomic, copy) NSString *incomeRecord;   //收入
@property (nonatomic, copy) NSString *fromId;
@property (nonatomic, copy) NSString *toId;
@property (nonatomic, copy) NSString *payType;
@property (nonatomic, copy) NSString *recordId;
@property (nonatomic, copy) NSString *sourceId;
@property (nonatomic, copy) NSString *sourceType;
@property (nonatomic, copy) NSString *sum;
@property (nonatomic, copy) NSString *time;
@property (nonatomic, copy) NSString *fromType; //1:收入 2:支出 0:全部
@property (nonatomic, copy) NSString *toType;   // 0全部(默认) 1收入 2支出
@property (nonatomic, copy) NSString *defray;//总支出
@property (nonatomic, copy) NSString *income;//总收入
@property (nonatomic, strong) CNLiveTradingRecordIconBeanModel *iconBean;

@property (nonatomic, copy) NSString *payImage;

@end

@interface CNLiveTradingRecordModel : NSObject
@property (nonatomic, assign) CGFloat defray;
@property (nonatomic, assign) CGFloat income;
@property (nonatomic, copy) NSString *lastPage;
@property (nonatomic, strong) NSArray *list;
@property (nonatomic, strong) NSArray *transferRecordList;

@end

NS_ASSUME_NONNULL_END
