//
//  CNLiveBalanceDetailBaseController.m
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright (c) 2019 153993236@qq.com. All rights reserved.
//

#import "CNLiveBalanceDetailBaseController.h"
#import "QMUIKit.h"
#import "MJExtension.h"
#import "CNLiveBaseKit.h"
#import "CNLiveCategory.h"
#import "CNLiveRefreshHeader.h"
#import "CNLiveRefreshFooter.h"

#import "CNLiveBalanceRequest.h"
#import "CNLiveTradingRecordCell.h"
#import "CNLiveTradingRecordModel.h"

@interface CNLiveBalanceDetailBaseController ()<UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *data;

@property (nonatomic, assign) NSInteger pageNo;
@property (nonatomic, assign) NSInteger pageSize;
@property (nonatomic, assign) BOOL isRefreshing;

@end

@implementation CNLiveBalanceDetailBaseController
static const CGFloat height = 44;
#pragma mark - 加载数据
- (void)loadData {
    __weak typeof(self) weakSelf = self;
    [CNLiveBalanceRequest getTradingRecordListWithID:self.ID type:[NSString stringWithFormat:@"%ld",self.type] pageNo:self.pageNo pageSize:self.pageSize block:^(BOOL isSuccess, NSDictionary * _Nonnull data, NSError *error) {
        __strong typeof(weakSelf) strongSelf = weakSelf;
        if(!strongSelf) return ;
        [strongSelf.tableView.mj_header endRefreshing];
        [strongSelf.tableView.mj_footer endRefreshing];
        strongSelf.isRefreshing = NO;

        if (error) {
            
            if (error.code == -1001||error.code == -1003||error.code == -1009) {
                [strongSelf.tableView showEmptyViewWithType:CNLiveCustomTipsTypeNoNet noData:strongSelf.data.count == 0 block:^{
                    [strongSelf.tableView.mj_header beginRefreshing];
                
                }];
            }else{
                [strongSelf.tableView showEmptyViewWithType:CNLiveCustomTipsTypeLoadFail noData:strongSelf.data.count == 0 block:^{
                    [strongSelf.tableView.mj_header beginRefreshing];
                
                }];
            }
            strongSelf.tableView.emptyView.top = 0;
            strongSelf.tableView.mj_footer.hidden = self.data.count == 0;
            
            return;
        }
        
        if (isSuccess) {
            if(strongSelf.pageNo == 1 && strongSelf.data.count>0){
                 [strongSelf.data removeAllObjects];
             }
             strongSelf.pageNo++;
            CNLiveTradingRecordModel *model = [CNLiveTradingRecordModel mj_objectWithKeyValues:data];
            if (model.list.count < strongSelf.pageSize) {
                 [strongSelf.tableView.mj_footer endRefreshingWithNoMoreData];
                 
             } else {
                 [strongSelf.tableView.mj_footer endRefreshing];
                 
             }
            [strongSelf.data addObjectsFromArray:model.list];
            UIImage *image = [strongSelf getImageWithImageName:@"cnlive_no_bill" bundleName:@"CNLiveBalanceModule" targetClass:[strongSelf class]];
            [strongSelf.tableView showEmptyViewWithImage:image text:@"您现在没有相关内容哦" buttonText:@"重新加载" noData:strongSelf.data.count == 0 block:nil];
            strongSelf.tableView.emptyView.top = 0;
            [strongSelf.tableView reloadData];

        }
        strongSelf.tableView.mj_footer.hidden = self.data.count == 0;
        [strongSelf.tableView reloadData];

    }];
    
}

- (void)loadMoreData{
    if(!_isRefreshing){
        _isRefreshing = YES;
        [self loadData];
    }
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

    self.pageNo = 1;
    self.pageSize = 20;
    self.isRefreshing = NO;

    [self createSubViews];
    [self.tableView.mj_header beginRefreshing];
    
}

- (void)createSubViews {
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
    
}

#pragma mark - JXCategoryListContentViewDelegate
- (UIView *)listView {
    return self.view;
}

#pragma mark - 懒加
- (NSMutableArray *)data{
    if (!_data) {
        _data = [NSMutableArray array];
    }
    return _data;
}

- (UITableView *)tableView{
    if(!_tableView){
        _tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, 0, SCREEN_WIDTH, SCREEN_HEIGHT-NavigationContentTop-height) style:UITableViewStylePlain];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.backgroundColor = [UIColor whiteColor];
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        [_tableView registerClass:[CNLiveTradingRecordCell class] forCellReuseIdentifier:kCNLiveTradingRecordCell];
        __weak __typeof(self)weakSelf = self;
        _tableView.mj_header = [CNLiveRefreshHeader headerWithRefreshingBlock:^{
            __strong typeof(weakSelf) strongSelf = weakSelf;
            if(!strongSelf) return ;
            strongSelf.pageNo = 1;
            [strongSelf loadMoreData];
        }];
        _tableView.mj_footer = [CNLiveRefreshFooter footerWithRefreshingTarget:self refreshingAction:@selector(loadMoreData)];

    }
    return _tableView;
}

@end
