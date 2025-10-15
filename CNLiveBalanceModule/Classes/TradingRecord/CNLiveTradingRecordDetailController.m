//
//  CNLiveTradingRecordDetailController.m
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright (c) 2019 153993236@qq.com. All rights reserved.
//

#import "CNLiveTradingRecordDetailController.h"
#import "MJExtension.h"
#import <SDWebImage/SDWebImage.h>
#import "QMUIKit.h"
#import "CNLiveNetworking.h"
#import "CNLiveEnvironment.h"

#import "CNUserInfoManager.h"
#import "CNLiveBaseKit.h"
#import "CNLiveCategory.h"

#import "CNLiveServices.h"
#import "CNLiveNavigationBar.h"

#import "CNLiveBalanceRequest.h"
#import "CNLiveTradingRecordView.h"
#import "CNLiveTradingRecordModel.h"
#import "CNLiveTradingRecordDetailModel.h"
#import "CNLiveTradingRecordDetailCell.h"
#import "CNLiveTradingRecordDetailHeaderView.h"
#import "CNLiveTradingRecordController.h"

@interface CNLiveTradingRecordDetailController ()<UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) CNLiveNavigationBar *navigationBar;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) CNLiveTradingRecordDetailHeaderView *headerView;
@property (nonatomic, strong) NSMutableArray *data;

@property (nonatomic, strong) CNLiveTradingRecordListModel *model;
@property (nonatomic, assign) TradingRecordDetailType type;

@property (nonatomic, copy) NSString *date;
@property (nonatomic, copy) NSString *startTime;
@property (nonatomic, copy) NSString *endTime;

@end

@implementation CNLiveTradingRecordDetailController
static const CGFloat height = 80;
#pragma mark - 初始化
- (instancetype)initWithType:(TradingRecordDetailType)type model:(CNLiveTradingRecordListModel *)model date:(NSString *)date startTime:(NSString *)startTime endTime:(NSString *)endTime{
    if(self = [super init]){
       self.type = type;
       self.model = model;
        
       self.date = date;
       self.startTime = startTime;
       self.endTime = endTime;
    }
    return self;
}

#pragma mark - 加载数据
- (void)loadData {
    __weak typeof(self) weakSelf = self;
    [CNLiveBalanceRequest getTradingRecordDetailWithModel:self.model block:^(BOOL isSuccess, NSDictionary * _Nonnull data, NSError *error) {
        __strong typeof(weakSelf) strongSelf = weakSelf;
        if(!strongSelf) return ;
        if (error) {
            if (error.code == -1001||error.code == -1003||error.code == -1009) {
            [strongSelf.tableView showEmptyViewWithType:CNLiveCustomTipsTypeNoNet   noData:strongSelf.data.count == 0 block:^{
                    [strongSelf loadData];

                }];
            }else{
            [strongSelf.tableView showEmptyViewWithType:CNLiveCustomTipsTypeLoadFail    noData:strongSelf.data.count == 0 block:^{
                    [strongSelf loadData];

                }];
            }
            strongSelf.tableView.emptyView.top = 0;            
            return;
        }
        if (isSuccess) {
            CNLiveTradingRecordDetailModel *model = [CNLiveTradingRecordDetailModel mj_objectWithKeyValues:data];
            strongSelf.data = [CNLiveBalanceRequest handleDataWithModel:model name:strongSelf.model.iconBean.nickName isAdd:strongSelf.type == TradingRecordDetailTypeDefault];
        }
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
    self.view.backgroundColor = [UIColor colorWithRed:242/255.0 green:242/255.0 blue:242/255.0 alpha:1.0];

    if (@available(iOS 11, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }
    else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }
    [self createSubViews];
    [self loadData];
    
}

- (void)createSubViews {
    [self.view addSubview:self.navigationBar];
    self.headerView.model = self.model;
    self.tableView.tableHeaderView = self.headerView;
    [self.view addSubview:self.tableView];
}

#pragma mark - UITableViewDelegate
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    CNLiveTradingRecordDetailModel *model = self.data[indexPath.row];
    return model.height;
}

#pragma mark - UITableViewDataSource
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.data.count;

}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    CNLiveTradingRecordDetailCell *cell = [tableView dequeueReusableCellWithIdentifier:kCNLiveTradingRecordDetailCell];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.model = self.data[indexPath.row];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    CNLiveTradingRecordDetailModel *model = self.data[indexPath.row];
    if([model.style isEqualToString:@"1"]){
        CNLiveTradingRecordController *vc = [[CNLiveTradingRecordController alloc]initWithType:TradingRecordTypeSpecial ID:self.model.toId date:self.date startTime:self.startTime endTime:self.endTime];
        [self.navigationController pushViewController:vc animated:YES];
        
    }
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

- (UITableView *)tableView{
    if(!_tableView){
        _tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, NavigationContentTop, SCREEN_WIDTH, SCREEN_HEIGHT-NavigationContentTop) style:UITableViewStylePlain];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.backgroundColor = [UIColor colorWithRed:242/255.0 green:242/255.0 blue:242/255.0 alpha:1.0];
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        [_tableView registerClass:[CNLiveTradingRecordDetailCell class] forCellReuseIdentifier:kCNLiveTradingRecordDetailCell];
    }
    return _tableView;
}
- (CNLiveTradingRecordDetailHeaderView *)headerView {
    if (!_headerView) {
        _headerView = [[CNLiveTradingRecordDetailHeaderView alloc] initWithFrame:CGRectMake(0, 0, SCREEN_WIDTH, 160)];
    }
    return _headerView;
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
