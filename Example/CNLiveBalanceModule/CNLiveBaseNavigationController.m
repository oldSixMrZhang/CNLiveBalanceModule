//
//  CNLiveBaseNavigationController.m
//  CNLiveBaseClass
//
//  Created by CNLive-zxw on 2019/12/14.
//  Copyright © 2019 153993236@qq.com. All rights reserved.
//

#import "CNLiveBaseNavigationController.h"
#import "UIViewController+NavigationBarHidden.h"
#import "CNLiveCategory.h"

@interface CNLiveBaseNavigationController ()<UIGestureRecognizerDelegate>

@end

@implementation CNLiveBaseNavigationController
#pragma mark - 生命周期
- (void)viewDidAppear:(BOOL)animated {
    __weak typeof(self) weakSelf = self;
    self.navigationController.interactivePopGestureRecognizer.delegate = weakSelf;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    self.delegate = self;
}

#pragma mark - 重写push方法
//重写push方法 push的控制器隐藏tabbar
- (void)pushViewController:(UIViewController *)viewController animated:(BOOL)animated {
    // 隐藏tabbar
    if (self.viewControllers.count > 0) {
        viewController.hidesBottomBarWhenPushed = YES;
    }
    //1.添加后退按钮
    [self addBackButton:viewController];
    [super pushViewController:viewController animated:animated];
}

//2 自定义后退按钮
- (void)addBackButton:(UIViewController *)viewController {
    //开启手势后退
    self.interactivePopGestureRecognizer.delegate = (id)self;
    //开启手势滑动后退
    if ([self respondsToSelector:@selector(interactivePopGestureRecognizer)]) {
        self.interactivePopGestureRecognizer.enabled = YES;
    }
    
    UIImage *image = [self getImageWithImageName:@"cnlive_back_black_b" bundleName:@"CNLiveBaseClass" targetClass:[self class]];
    UIImage *originalImage = [image imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    
    //设置导航栏返回按钮
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
    btn.frame = CGRectMake(0, 0, 44, 44);
    [btn setImage:originalImage forState:UIControlStateNormal];
    [btn setContentHorizontalAlignment:UIControlContentHorizontalAlignmentLeft];
    [btn addTarget:self action:@selector(goBack) forControlEvents:UIControlEventTouchUpInside];
    UIBarButtonItem *leftItem = [[UIBarButtonItem alloc]initWithCustomView:btn];
    viewController.navigationItem.leftBarButtonItem = leftItem;
}

//点击后退的时候执行的方法
- (void)goBack {
    [self popViewControllerAnimated:YES];
}

#pragma mark - UINavigationControllerDelegate
- (void)navigationController:(UINavigationController *)navigationController willShowViewController:(UIViewController *)viewController animated:(BOOL)animated {
    if (viewController.navigationBarHidden != self.navigationBarHidden) {
        [self setNavigationBarHidden:viewController.navigationBarHidden animated:animated];
    }
}

#pragma mark - UIGestureRecognizerDelegate
- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gestureRecognizer {
    // 注意：只有非根控制器才有滑动返回功能，根控制器没有。
    // 判断导航控制器是否只有一个子控制器，如果只有一个子控制器，肯定是根控制器
    if (self.childViewControllers.count == 1) {
        // 表示用户在根控制器界面，就不需要触发滑动手势，
        return NO;
    }
    return YES;
}

/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
