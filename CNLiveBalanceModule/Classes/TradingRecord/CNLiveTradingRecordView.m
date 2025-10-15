//
//  CNLiveTradingRecordView.m
//  CNLiveBalanceModule
//
//  Created by 153993236@qq.com on 11/12/2019.
//  Copyright © 2019 153993236@qq.com. All rights reserved.
//

#import "CNLiveTradingRecordView.h"
#import "QMUIKit.h"
#import <Masonry/Masonry.h>
#import "CNLiveCategory.h"
#import "CNLiveBaseKit.h"
#import "PGDatePickManager.h"
#import "CNLiveBalanceRequest.h"

#import "CNLiveTradingRecordModel.h"

@interface CNLiveTradingRecordView ()<PGDatePickerDelegate>
@property (nonatomic, strong) QMUIButton *switchTime;
@property (nonatomic, strong) UILabel *paymentsAmount;
@property (nonatomic, strong) UIButton *paymentsBill;

@end

@implementation CNLiveTradingRecordView
static const NSInteger margin = 20;
static const NSInteger height = 30;

- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if(self){
        self.userInteractionEnabled = YES;
        self.backgroundColor = [UIColor clearColor];
        [self createSubViews];
    }
    return self;
}


- (void)createSubViews {
    [self addSubview:self.switchTime];
    [self addSubview:self.paymentsAmount];
    [self addSubview:self.paymentsBill];
    
    [_switchTime mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.mas_top).with.offset(margin/2.0);
        make.left.equalTo(self.mas_left).with.offset(margin);
        make.width.offset(120);
        make.height.offset(height);

    }];
    [_paymentsAmount mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(_switchTime.mas_bottom);
        make.left.equalTo(_switchTime.mas_left);
        make.height.offset(height);

    }];
    [_paymentsBill mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.mas_bottom).with.offset(-10);
        make.right.equalTo(self.mas_right).with.offset(-margin);
        make.width.height.offset(height);

    }];
    
}

- (void)setModel:(CNLiveTradingRecordModel *)model{
    _model = model;
    _paymentsAmount.text = [NSString stringWithFormat:@"支出 ¥%.2f  收入 ¥%.2f",model.defray,model.income];
}

- (void)setIsShow:(BOOL)isShow{
    _isShow = isShow;
    _paymentsBill.hidden = !isShow;
}

- (void)setDate:(NSString *)date{
    if (date&&![date isEqualToString:@""]) {
        _date = date;
        [_switchTime setTitle:date forState:UIControlStateNormal];
    }
}

#pragma mark - PGDatePickerDelegate
- (void)datePicker:(PGDatePicker *)datePicker didSelectDate:(NSDateComponents *)dateComponents{
    dateComponents.day = 1;
    NSCalendar *calendar = [NSCalendar currentCalendar];
    NSDate *date = [calendar dateFromComponents:dateComponents];
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    [dateFormatter setLocale:[NSLocale currentLocale]];
    [dateFormatter setDateFormat:@"yyyy年M月"];
    NSString *value = [dateFormatter stringFromDate:date];
    [_switchTime setTitle:value forState:UIControlStateNormal];

    NSArray *times = [CNLiveBalanceRequest getMonthFirstAndLastDayWithDate:date];
    NSLog(@"%@",times);
    if (self.delegate && [self.delegate respondsToSelector:@selector(tradingRecordView:date:startTime:endTime:)]) {
        [self.delegate tradingRecordView:self date:value startTime:times.firstObject endTime:times.lastObject];
    }
    
}

/*
 // Only override drawRect: if you perform custom drawing.
 // An empty implementation adversely affects performance during animation.
 - (void)drawRect:(CGRect)rect {
 // Drawing code
 }
 */

#pragma mark - 响应方法
- (void)switchTimeDidClicked:(UIButton *)btn{
    PGDatePickManager *datePickManager = [[PGDatePickManager alloc] init];
    datePickManager.style = PGDatePickManagerStyleSheet;
    datePickManager.isShadeBackground = true;

    datePickManager.cancelButtonTextColor = RGB(136, 136, 136);
    datePickManager.confirmButtonTextColor = RGB(33, 188, 35);
    
    PGDatePicker *datePicker = datePickManager.datePicker;
    datePicker.isHiddenMiddleText = false;
    datePicker.delegate = self;
    datePicker.datePickerType = PGDatePickerTypeLine;
    datePicker.datePickerMode = PGDatePickerModeYearAndMonth;
    datePicker.lineBackgroundColor = RGB(232, 232, 232);
    datePicker.textColorOfSelectedRow = KBlack51Color;
    datePicker.textColorOfOtherRow = RGB(169, 169, 169);
    
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc]init];
    dateFormatter.dateFormat = @"yyyy年MM月";
    //获取当前时间日期
    NSString *dateString = [dateFormatter stringFromDate:[NSDate date]];
    datePicker.minimumDate = [dateFormatter dateFromString:@"2017年1月"];
    datePicker.maximumDate = [dateFormatter dateFromString:dateString];
    [(UIViewController *)self.delegate presentViewController:datePickManager animated:NO completion:nil];
    
}

- (void)paymentsBillDidClicked:(UIButton *)btn{
    if (self.delegate && [self.delegate respondsToSelector:@selector(pushToMonthBillController)]) {
         [self.delegate pushToMonthBillController];
     }
}

#pragma mark - 懒加载
- (QMUIButton *)switchTime {
    if (!_switchTime) {
        _switchTime = [QMUIButton buttonWithType:UIButtonTypeCustom];
        _switchTime.adjustsImageWhenHighlighted = NO;
        NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
        [formatter setDateFormat:@"yyyy年M月"];
        NSString *dateTime = [formatter stringFromDate:[NSDate date]];
        [_switchTime setTitle:dateTime forState:UIControlStateNormal];
        [_switchTime setTitleColor:[UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:1.0] forState:UIControlStateNormal];
        _switchTime.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
        UIImage *xw_image = [self getImageWithImageName:@"record_switch_time" bundleName:@"CNLiveBalanceModule" targetClass:[self class]];
        [_switchTime setImage:[xw_image imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal] forState:UIControlStateNormal];
        _switchTime.titleLabel.font = UIFontCNMake(17);
        [_switchTime addTarget:self action:@selector(switchTimeDidClicked:) forControlEvents:UIControlEventTouchUpInside];
        _switchTime.imagePosition = QMUIButtonImagePositionRight;
        _switchTime.spacingBetweenImageAndTitle = 8;
        
    }
    return _switchTime;
}

- (UILabel *)paymentsAmount {
    if (!_paymentsAmount) {
        _paymentsAmount = [[UILabel alloc] init];
        [_paymentsAmount setFont:UIFontCNMake(12.0)];
        _paymentsAmount.textColor = [UIColor colorWithRed:152/255.0 green:152/255.0 blue:152/255.0 alpha:1.0];
        _paymentsAmount.text = @"支出 ¥0.00  收入 ¥0.00";
    }
    return _paymentsAmount;
}

- (UIButton *)paymentsBill {
    if (!_paymentsBill) {
        _paymentsBill = [UIButton buttonWithType:UIButtonTypeCustom];
        _paymentsBill.adjustsImageWhenHighlighted = NO;
        UIImage *xw_image = [self getImageWithImageName:@"record_payments_bill" bundleName:@"CNLiveBalanceModule" targetClass:[self class]];
        [_paymentsBill setImage:[xw_image imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal] forState:UIControlStateNormal];
        [_paymentsBill setContentHorizontalAlignment:UIControlContentHorizontalAlignmentRight];
        [_paymentsBill addTarget:self action:@selector(paymentsBillDidClicked:) forControlEvents:UIControlEventTouchUpInside];
    }
    return _paymentsBill;
}


@end
