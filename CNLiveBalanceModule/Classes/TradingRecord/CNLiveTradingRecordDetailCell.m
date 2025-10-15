//
//  CNLiveTradingRecordDetailCell.m
//  CNLiveBalanceModule
//
//  Created by CNLive-zxw on 2019/9/6.
//  Copyright © 2019 153993236@qq.com. All rights reserved.
//

#import "CNLiveTradingRecordDetailCell.h"
#import <Masonry/Masonry.h>
#import <SDWebImage/SDWebImage.h>

#import "CNLiveCategory.h"
#import "CNLiveBaseKit.h"

#import "CNLiveTradingRecordDetailModel.h"

@interface CNLiveTradingRecordDetailCell()
@property (nonatomic, strong) UILabel *title;
@property (nonatomic, strong) UILabel *content;
@property (nonatomic, strong) UIImageView *front;
@property (nonatomic, strong) UIView *line;

@end

@implementation CNLiveTradingRecordDetailCell
static const NSInteger margin = 15;

- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.contentView.backgroundColor = [UIColor whiteColor];
        [self.contentView addSubview:self.title];
        [self.contentView addSubview:self.content];
        [self.contentView addSubview:self.line];
        [self.contentView addSubview:self.front];

    }
    return self;
}
- (void)setModel:(CNLiveTradingRecordDetailModel *)model{
    _model = model;
    _title.text = model.title;
    _content.text = model.content;
    if([model.style isEqualToString:@"1"]){
        _front.hidden = NO;
        _content.hidden = YES;
        
    }else{
        _front.hidden = YES;
        _content.hidden = NO;

    }
    [self xw_layoutSubviews];

}

- (void)xw_layoutSubviews{
    [_line mas_makeConstraints:^(MASConstraintMaker *make) {
         make.left.equalTo(self.contentView.mas_left).with.offset(0);
         make.right.equalTo(self.contentView.mas_right).with.offset(0);
         make.top.equalTo(self.contentView.mas_top).with.offset(0);
         make.height.offset(self.model.lineHeight);
         
     }];
    
    [_title mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.line.mas_bottom);
        make.bottom.equalTo(self.contentView.mas_bottom);
        make.left.equalTo(self.contentView.mas_left).with.offset(margin);

    }];

    [_content mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.line.mas_bottom);
        make.bottom.equalTo(self.contentView.mas_bottom);
        make.left.equalTo(self.title.mas_right).with.offset(margin);
        make.right.equalTo(self.contentView.mas_right).with.offset(-margin);

    }];
    
    [_front mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.line.mas_bottom);
        make.bottom.equalTo(self.contentView.mas_bottom);
        make.right.equalTo(self.contentView.mas_right).with.offset(-margin);
        make.width.with.offset(margin);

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
- (UILabel *)title {
    if (!_title) {
        _title = [[UILabel alloc] init];
        _title.numberOfLines = 1;
        _title.textColor = [UIColor colorWithRed:136/255.0 green:136/255.0 blue:136/255.0 alpha:1.0];
        _title.font = UIFontCNMake(15.0);
    }
    return _title;
}

- (UILabel *)content {
    if (!_content) {
        _content = [[UILabel alloc] init];
        _content.textColor = [UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:1.0];
        _content.font = UIFontCNMake(15.0);
        _content.numberOfLines = 2;
        _content.lineBreakMode = NSLineBreakByTruncatingTail;
        _content.textAlignment = NSTextAlignmentRight;
    }
    return _content;
}

- (UIView *)line {
    if (!_line) {
        _line = [[UIView alloc] init];
        _line.backgroundColor = [UIColor colorWithRed:242/255.0 green:242/255.0 blue:242/255.0 alpha:1.0];
    }
    return _line;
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

