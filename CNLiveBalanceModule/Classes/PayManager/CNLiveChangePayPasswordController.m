//
//  CNLiveChangePayPasswordController.m
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright (c) 2019 153993236@qq.com. All rights reserved.
//

#import "CNLiveChangePayPasswordController.h"
#import "MJExtension.h"
#import <SDWebImage/SDWebImage.h>
#import "QMUIKit.h"

#import "CNUserInfoManager.h"
#import "CNLiveBaseKit.h"
#import "CNLiveServices.h"
#import "CNLiveCategory.h"
#import "CNLiveNavigationBar.h"

#import "CNLiveBalanceRequest.h"

@interface CNLiveChangePayPasswordController ()
@property (nonatomic, strong) CNLiveNavigationBar *navigationBar;
@property (nonatomic, strong) CNLiveChangePayPasswordView *changePayPasswordView;

@property (nonatomic, assign) CNLiveChangePayPasswordType type;

@end

@implementation CNLiveChangePayPasswordController
- (instancetype)initWithType:(CNLiveChangePayPasswordType)type{
    if(self = [super init]){
        self.type = type;
    }
    return self;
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
    }
    else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }

    [self createSubViews];
    
}

- (void)createSubViews {
    [self.view addSubview:self.changePayPasswordView];
    [self.view addSubview:self.navigationBar];
}

#pragma mark - 懒加载
- (CNLiveNavigationBar *)navigationBar {
    if (!_navigationBar) {
        _navigationBar = [CNLiveNavigationBar navigationBar];
        _navigationBar.title.text = @"修改支付密码";
        __weak typeof(self) weakSelf = self;
        _navigationBar.onClickLeftButton = ^{
            __strong typeof(weakSelf) strongSelf = weakSelf;
            if(!strongSelf) return ;
            [strongSelf goBack];
        };
    }
    return _navigationBar;
}

- (CNLiveChangePayPasswordView *)changePayPasswordView{
    if(!_changePayPasswordView){
        _changePayPasswordView = [[CNLiveChangePayPasswordView alloc]initWithFrame:CGRectMake(0, NavigationContentTop, SCREEN_WIDTH, 170) type:self.type];
    }
    return _changePayPasswordView;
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
