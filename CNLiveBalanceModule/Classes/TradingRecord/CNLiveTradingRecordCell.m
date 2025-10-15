//
//  CNLiveTradingRecordCell.m
//  CNLiveBalanceModule
//
//  Created by CNLive-zxw on 2019/9/6.
//  Copyright © 2019 153993236@qq.com. All rights reserved.
//

#import "CNLiveTradingRecordCell.h"
#import <Masonry/Masonry.h>
#import <SDWebImage/SDWebImage.h>

#import "CNLiveCategory.h"
#import "CNLiveBaseKit.h"

#import "CNLiveTradingRecordModel.h"

@interface CNLiveTradingRecordCell()
@property (nonatomic, strong) UIImageView *shopIcon;
@property (nonatomic, strong) UILabel *title;
@property (nonatomic, strong) UILabel *time;


@property (nonatomic, strong) UIImageView *payIcon;
@property (nonatomic, strong) UILabel *price;
@property (nonatomic, strong) UIView *line;

@end

@implementation CNLiveTradingRecordCell
static const NSInteger margin = 15;
static const NSInteger height = 25;

- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.contentView.backgroundColor = [UIColor whiteColor];

        [self.contentView addSubview:self.shopIcon];
        [self.contentView addSubview:self.title];
        [self.contentView addSubview:self.time];
        
        [self.contentView addSubview:self.payIcon];
        [self.contentView addSubview:self.price];
        [self.contentView addSubview:self.line];

        [self xw_layoutSubviews];

    }
    return self;
}
- (void)setModel:(CNLiveTradingRecordListModel *)model{
    _model = model;
    [self.shopIcon sd_setImageWithURL:[NSURL URLWithString:model.iconBean.image] placeholderImage:[UIImage imageNamed:@"fenlei_touxiang2"]];
    _title.text = model.iconBean.nickName;
    _time.text = model.time;

    if (![model.sum containsString:@"-"]) {
        _price.text = [NSString stringWithFormat:@"+%@",model.sum];
    } else {
        _price.text = model.sum;
    }
    UIImage *image = [self getImageWithImageName:model.payImage bundleName:@"CNLiveBalanceModule" targetClass:[self class]];
    _payIcon.image = image;

}

- (void)xw_layoutSubviews{
    [_shopIcon mas_updateConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.contentView.mas_left).with.offset(margin);
        make.centerY.equalTo(self.contentView.mas_centerY);
        make.width.height.offset(40);

     }];
    
    [_title mas_updateConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView.mas_top).with.offset(margin);
        make.left.equalTo(self.shopIcon.mas_right).with.offset(margin);
        make.height.offset(height);

    }];

    [_time mas_updateConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.title.mas_bottom);
        make.left.equalTo(self.title.mas_left);
        make.height.offset(height);

    }];
    
    [_payIcon mas_updateConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.title.mas_centerY);
        make.right.equalTo(self.contentView.mas_right).with.offset(-margin);
        make.width.offset(55);
        make.height.offset(15);

    }];
    
    [_price mas_updateConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.payIcon.mas_bottom);
        make.right.equalTo(self.payIcon.mas_right);
        make.bottom.equalTo(self.contentView.mas_bottom).with.offset(-10);

    }];
    
    [_line mas_updateConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.contentView.mas_left).with.offset(0);
        make.right.equalTo(self.contentView.mas_right).with.offset(0);
        make.bottom.equalTo(self.contentView.mas_bottom).with.offset(-0);
        make.height.offset(0.5);
        
    }];

}

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
    
    // Configure the view for the selected state
}

#pragma mark - 懒加载
- (UIImageView *)shopIcon {
    if (!_shopIcon) {
        _shopIcon = [[UIImageView alloc] initWithFrame:CGRectMake(0, 0, 40, 40)];
        UIImage *xw_image = [self getImageWithImageName:@"default_avatar_f" bundleName:@"CNLiveBalanceModule" targetClass:[self class]];
        _shopIcon.image = xw_image;
        _shopIcon.contentMode = UIViewContentModeScaleAspectFill;
        _shopIcon.layer.cornerRadius = 20;
        _shopIcon.layer.masksToBounds = YES;
    }
    return _shopIcon;
}

- (UILabel *)title {
    if (!_title) {
        _title = [[UILabel alloc] init];
        _title.numberOfLines = 1;
        _title.textColor = [UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:1.0];
        _title.font = UIFontCNMake(16.0);
    }
    return _title;
}

- (UILabel *)time {
    if (!_time) {
        _time = [[UILabel alloc] init];
        _time.numberOfLines = 1;
        _time.textColor = [UIColor colorWithRed:153/255.0 green:153/255.0 blue:153/255.0 alpha:1.0];
        _time.font = UIFontCNMake(12.0);
    }
    return _time;
}

- (UIImageView *)payIcon {
    if (!_payIcon) {
        _payIcon = [[UIImageView alloc] init];
        UIImage *xw_image = [self getImageWithImageName:@"default_avatar_f" bundleName:@"CNLiveBalanceModule" targetClass:[self class]];
        _payIcon.image = xw_image;
    }
    return _payIcon;
}

- (UILabel *)price {
    if (!_price) {
        _price = [[UILabel alloc] init];
        _price.numberOfLines = 1;
        _price.textColor = [UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:1.0];
        _price.font = UIFontCNMake(18.0);
        _price.textAlignment = NSTextAlignmentRight;
    }
    return _price;
}


- (UIView *)line {
    if (!_line) {
        _line = [[UIView alloc] init];
        _line.backgroundColor = [UIColor colorWithRed:242/255.0 green:242/255.0 blue:242/255.0 alpha:1.0];
    }
    return _line;
}

@end

