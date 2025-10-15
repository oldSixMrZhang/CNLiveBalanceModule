//
//  CNLiveTradingRecordController.m
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright (c) 2019 153993236@qq.com. All rights reserved.
//

#import "CNLiveTradingRecordController.h"
#import "MJExtension.h"
#import <SDWebImage/SDWebImage.h>
#import "QMUIKit.h"
#import "CNLiveNetworking.h"
#import "CNLiveEnvironment.h"

#import "CNUserInfoManager.h"
#import "CNLiveBaseKit.h"
#import "CNLiveCategory.h"
#import "CNLiveRefreshHeader.h"

#import "CNLiveServices.h"
#import "CNLiveNavigationBar.h"


#import "CNLiveBalanceRequest.h"

#import "CNLiveTradingRecordView.h"
#import "CNLiveMonthBillController.h" //月账单
#import "CNLiveTradingRecordModel.h"
#import "CNLiveTradingRecordCell.h"
#import "CNLiveTradingRecordDetailController.h"

@interface CNLiveTradingRecordController ()<UITableViewDelegate, UITableViewDataSource,CNLiveTradingRecordViewDelegate>
@property (nonatomic, strong) CNLiveNavigationBar *navigationBar;
@property (nonatomic, strong) CNLiveTradingRecordView *tradingRecordView;
@property (nonatomic, strong) UITableView *tableView;

@property (nonatomic, strong) NSMutableArray *data;
@property (nonatomic, assign) NSInteger pageNo;

//type: 0 -> 个人中心交易记录  1 -> 查看与此商户的交易记录
@property (nonatomic, assign) TradingRecordType type;

//ID: 0 -> 用户id  1 -> 查看与此商户的交易记录 toId
@property (nonatomic, copy) NSString *ID;

@property (nonatomic, copy) NSString *date;
@property (nonatomic, copy) NSString *startTime;
@property (nonatomic, copy) NSString *endTime;

@end

@implementation CNLiveTradingRecordController
static const CGFloat height = 80;
#pragma mark - 初始化
- (instancetype)initWithType:(TradingRecordType)type ID:(NSString *)ID date:(NSString *)date startTime:(NSString *)startTime endTime:(NSString *)endTime{
    if(self = [super init]){
        self.type = type;
        self.ID = ID;
         
        self.date = date;
        self.startTime = startTime;
        self.endTime = endTime;
     }
     return self;
}

#pragma mark - 加载数据
- (void)loadData {
    __weak typeof(self) weakSelf = self;
    [CNLiveBalanceRequest getTradingRecordListWithType:self.type == TradingRecordTypeDefault?@"0":@"Special" ID:self.ID startTime:self.startTime endTime:self.endTime block:^(BOOL isSuccess, NSDictionary * _Nonnull data, NSError *error) {
        __strong typeof(weakSelf) strongSelf = weakSelf;
        if(!strongSelf) return ;
        [strongSelf.tableView.mj_header endRefreshing];
        [strongSelf.tableView.mj_footer endRefreshing];
        if (error) {
            if (error.code == -1001||error.code == -1003||error.code == -1009) {
            [strongSelf.tableView showEmptyViewWithType:CNLiveCustomTipsTypeNoNet   noData:strongSelf.data.count == 0 block:^{
                    [strongSelf.tableView.mj_header beginRefreshing];
            
                }];
            }else{
            [strongSelf.tableView showEmptyViewWithType:CNLiveCustomTipsTypeLoadFail    noData:strongSelf.data.count == 0 block:^{
                    [strongSelf.tableView.mj_header beginRefreshing];
            
                }];
            }
            strongSelf.tableView.emptyView.top = 0;
            strongSelf.tableView.mj_footer.hidden = self.data.count == 0;
            
            return;
        }
        
        if (isSuccess) {
            CNLiveTradingRecordModel *model = [CNLiveTradingRecordModel mj_objectWithKeyValues:data];
            if(strongSelf.pageNo == 1&&strongSelf.data.count > 0){
                [strongSelf.data removeAllObjects];
            }
            [strongSelf.data addObjectsFromArray:strongSelf.type == TradingRecordTypeDefault?model.list:model.transferRecordList];
            UIImage *image = [self getImageWithImageName:@"cnlive_no_bill" bundleName:@"CNLiveBalanceModule" targetClass:[self class]];
            [strongSelf.tableView showEmptyViewWithImage:image text:@"您现在没有相关内容哦" buttonText:@"重新加载" noData:strongSelf.data.count == 0 block:nil];
            strongSelf.tableView.emptyView.top = 0;
            strongSelf.tradingRecordView.model = model;
        }
        strongSelf.tableView.mj_footer.hidden = self.data.count == 0;
        [strongSelf.tableView reloadData];
    }];
    
}

#pragma mark - 生命周期
- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    self.navigationController.navigationBarHidden = YES;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    if (@available(iOS 11, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }
    else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }
    [self createSubViews];
    
    NSArray *times = [CNLiveBalanceRequest getMonthFirstAndLastDayWithDate:[NSDate date]];
        
    self.startTime = self.startTime?self.startTime:times.firstObject;
    self.endTime = self.endTime?self.endTime:times.lastObject;
    self.pageNo = 1;

    [self.tableView.mj_header beginRefreshing];

}

- (void)createSubViews {
    [self.view addSubview:self.navigationBar];
    [self.view addSubview:self.tradingRecordView];
    [self.view addSubview:self.tableView];
}

#pragma mark - UITableViewDelegate
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return 80.0;
}

#pragma mark - UITableViewDataSource
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.data.count;

}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    CNLiveTradingRecordCell *cell = [tableView dequeueReusableCellWithIdentifier:kCNLiveTradingRecordCell];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.model = self.data[indexPath.row];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    if(self.type == TradingRecordTypeSpecial){
        CNLiveTradingRecordListModel *model = self.data[indexPath.row];
        CNLiveTradingRecordDetailController *vc = [[CNLiveTradingRecordDetailController alloc]initWithType:TradingRecordDetailTypeSpecial model:model date:self.date startTime:self.startTime endTime:self.endTime];
        [self.navigationController pushViewController:vc animated:YES];
    }else{
        CNLiveTradingRecordListModel *model = self.data[indexPath.row];
        CNLiveTradingRecordDetailController *vc = [[CNLiveTradingRecordDetailController alloc]initWithType:TradingRecordDetailTypeDefault model:model date:self.date startTime:self.startTime endTime:self.endTime];
        [self.navigationController pushViewController:vc animated:YES];
    }

}

#pragma mark - CNLiveTradingRecordViewDelegate
- (void)tradingRecordView:(CNLiveTradingRecordView *)view date:(NSString *)date startTime:(NSString *)startTime endTime:(NSString *)endTime{
    self.date = date;
    self.startTime = startTime;
    self.endTime = endTime;
    [self loadData];
}
- (void)setDate:(NSString *)date{
    _date = date;
    _tradingRecordView.date = date;

}
- (void)pushToMonthBillController{
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    [formatter setDateFormat:@"yyyy年M月"];
    NSString *dateTime = [formatter stringFromDate:[NSDate date]];
    CNLiveMonthBillController *vc = [[CNLiveMonthBillController alloc]initWithDate:self.date?self.date:dateTime startTime:self.startTime endTime:self.endTime];
    [self.navigationController pushViewController:vc animated:YES];
}

#pragma mark - 懒加载
- (NSMutableArray *)data {
    if (!_data) {
        _data = [[NSMutableArray alloc] init];
    }
    return _data;
}
- (CNLiveNavigationBar *)navigationBar {
    if (!_navigationBar) {
        _navigationBar = [CNLiveNavigationBar navigationBar];
        _navigationBar.title.text = @"交易记录";
        __weak typeof(self) weakSelf = self;
        _navigationBar.onClickLeftButton = ^{
            __strong typeof(weakSelf) strongSelf = weakSelf;
            if(!strongSelf) return ;
            [strongSelf goBack];
        };
    }
    return _navigationBar;
}
- (CNLiveTradingRecordView *)tradingRecordView{
    if(!_tradingRecordView){
        _tradingRecordView = [[CNLiveTradingRecordView alloc]initWithFrame:CGRectMake(0, NavigationContentTop, SCREEN_WIDTH, height)];
        _tradingRecordView.backgroundColor = [UIColor colorWithRed:242/255.0 green:242/255.0 blue:242/255.0 alpha:1.0];
        _tradingRecordView.delegate = self;
        _tradingRecordView.isShow = self.type == TradingRecordTypeDefault;
        _tradingRecordView.date = self.date;
    }
    return _tradingRecordView;
}
- (UITableView *)tableView{
    if(!_tableView){
        _tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, NavigationContentTop+height, SCREEN_WIDTH, SCREEN_HEIGHT-NavigationContentTop-height) style:UITableViewStylePlain];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.backgroundColor = [UIColor whiteColor];
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        [_tableView registerClass:[CNLiveTradingRecordCell class] forCellReuseIdentifier:kCNLiveTradingRecordCell];
        _tableView.mj_header = [CNLiveRefreshHeader headerWithRefreshingTarget:self refreshingAction:@selector(loadData)];

    }
    return _tableView;
}
#pragma mark - 响应方法
- (void)goBack {
    if (self.presentingViewController != nil) {
        [self dismissViewControllerAnimated:YES completion:nil];
    }
    else {
        [self.navigationController popViewControllerAnimated:YES];
    }
}

@end
