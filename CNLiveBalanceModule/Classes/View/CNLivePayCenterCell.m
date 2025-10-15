//
//  CNLivePayCenterCell.m
//  CNLiveBalanceModule
//
//  Created by CNLive-zxw on 2019/9/6.
//  Copyright © 2019 153993236@qq.com. All rights reserved.
//

#import "CNLivePayCenterCell.h"
#import <Masonry/Masonry.h>
#import "CNLiveCategory.h"
#import "CNLiveBaseKit.h"

#import "CNLiveBalanceModel.h"


@interface CNLivePayCenterCell()
@property (nonatomic, strong) UIView *line;
@property (nonatomic, strong) UILabel *title;
@property (nonatomic, strong) UIImageView *front;

@end

@implementation CNLivePayCenterCell
static const NSInteger margin = 12;
#pragma mark - 初始化
- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.contentView.backgroundColor = [UIColor whiteColor];

        [self.contentView addSubview:self.line];
        [self.contentView addSubview:self.title];
        [self.contentView addSubview:self.front];

    }
    return self;
}

- (void)xw_layoutSubviews{

    [_line mas_updateConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.contentView.mas_left).with.offset(0);
        make.right.equalTo(self.contentView.mas_right).with.offset(0);
        make.top.equalTo(self.contentView.mas_top).with.offset(0);
        make.height.offset(self.model.lineHeight);
        
    }];
    
    [_title mas_updateConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.line.mas_left).with.offset(margin);
        make.top.equalTo(self.line.mas_bottom).with.offset(0);
        make.height.offset(self.model.height-self.model.lineHeight);
        
    }];

    [_front mas_updateConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.line.mas_right).with.offset(-margin);
        make.top.equalTo(self.title.mas_top).with.offset(0);
        make.width.with.offset(margin);
        make.height.equalTo(self.title.mas_height);

    }];

}

#pragma mark - 数据
- (void)setModel:(CNLiveBalanceModel *)model{
    _model = model;
    _title.text = model.title;
    [self xw_layoutSubviews];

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
- (UIView *)line {
    if (!_line) {
        _line = [[UIView alloc] init];
        _line.backgroundColor = [UIColor colorWithRed:242/255.0 green:242/255.0 blue:242/255.0 alpha:1.0];
    }
    return _line;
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

- (UIImageView *)front {
    if (!_front) {
        _front = [[UIImageView alloc] init];
        UIImage *xw_image = [self getImageWithImageName:@"mine_info_front" bundleName:@"CNLiveBalanceModule" targetClass:[self class]];
        _front.image = xw_image;
        _front.contentMode = UIViewContentModeCenter;
    }
    return _front;
}

@end

