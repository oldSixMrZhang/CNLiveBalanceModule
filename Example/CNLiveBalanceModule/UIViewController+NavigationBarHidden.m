//
//  UIViewController+NavigationBarHidden.m
//  CNLiveBaseClass
//
//  Created by CNLive-zxw on 2019/12/13.
//  Copyright © 2019 153993236@qq.com. All rights reserved.
//

#import "UIViewController+NavigationBarHidden.h"
#import <objc/runtime.h>

@implementation UIViewController (NavigationBarHidden)
- (BOOL)navigationBarHidden{
    return [objc_getAssociatedObject(self, @selector(navigationBarHidden)) boolValue];
}

- (void)setNavigationBarHidden:(BOOL)navigationBarHidden{
    objc_setAssociatedObject(self, @selector(navigationBarHidden), @(navigationBarHidden), OBJC_ASSOCIATION_ASSIGN);
}

@end
