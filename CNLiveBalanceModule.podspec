#
# Be sure to run `pod lib lint CNLiveBalanceModule.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'CNLiveBalanceModule'
  s.version          = '0.0.1'
  s.summary          = 'CNLiveBalanceModulee.'

# This description is used to generate tags and improve search results.
#   * Think: What does it do? Why did you write it? What is the focus?
#   * Try to keep it short, snappy and to the point.
#   * Write the description between the DESC delimiters below.
#   * Finally, don't worry about the indent, CocoaPods strips it!

  s.description      = <<-DESC
TODO: 网家家-余额模块.
                       DESC

  s.homepage         = 'http://bj.gitlab.cnlive.com/ios-team/CNLiveBalanceModule'
  # s.screenshots     = 'www.example.com/screenshots_1', 'www.example.com/screenshots_2'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { '153993236@qq.com' => 'zhangxiaowen@cnlive.com' }
  s.source           = { :git => 'http://bj.gitlab.cnlive.com/ios-team/CNLiveBalanceModule.git', :tag => s.version.to_s }
  # s.social_media_url = 'https://twitter.com/<TWITTER_USERNAME>'

  s.ios.deployment_target = '9.0'

#  s.source_files = 'CNLiveBalanceModule/Classes/**/*'
  
  # Module
  s.subspec 'Module' do |ss|
      ss.source_files = 'CNLiveBalanceModule/Classes/Module/*.{h,m}'
      ss.dependency 'CNLiveBalanceModule/Controller'
  end
  
  # Controller
  s.subspec 'Controller' do |ss|
      ss.source_files = 'CNLiveBalanceModule/Classes/Controller/*.{h,m}'
      ss.dependency 'CNLiveBalanceModule/PayCenter'
      ss.dependency 'CNLiveBalanceModule/Detail'
      ss.dependency 'CNLiveBalanceModule/View'
  end
  
  # View
  s.subspec 'View' do |ss|
      ss.source_files = 'CNLiveBalanceModule/Classes/View/*.{h,m}'
      ss.dependency 'CNLiveBalanceModule/Model'
  end
   
  # Model
  s.subspec 'Model' do |ss|
      ss.source_files = 'CNLiveBalanceModule/Classes/Model/*.{h,m}'
  end

  # Detail 明细
  s.subspec 'Detail' do |ss|
      ss.source_files = 'CNLiveBalanceModule/Classes/Detail/*.{h,m}'
      ss.dependency 'CNLiveBalanceModule/TradingRecord'
      ss.dependency 'CNLiveBalanceModule/View'
  end
  
  # PayCenter 支付中心
  s.subspec 'PayCenter' do |ss|
      ss.source_files = 'CNLiveBalanceModule/Classes/PayCenter/*.{h,m}'
      ss.dependency 'CNLiveBalanceModule/TradingRecord'
      ss.dependency 'CNLiveBalanceModule/PayManager'
      ss.dependency 'CNLiveBalanceModule/View'
  end
  
  # TradingRecord 交易记录
  s.subspec 'TradingRecord' do |ss|
      ss.source_files = 'CNLiveBalanceModule/Classes/TradingRecord/*.{h,m}'
      ss.dependency 'CNLiveBalanceModule/View'
  end
  
  # PayManager 支付管理
  s.subspec 'PayManager' do |ss|
      ss.source_files = 'CNLiveBalanceModule/Classes/PayManager/*.{h,m}'
      ss.dependency 'CNLiveBalanceModule/View'
  end
  
  s.resource_bundles = {
    'CNLiveBalanceModule' => ['CNLiveBalanceModule/Assets/CNLiveBalanceModule.xcassets']
  }

  # s.public_header_files = 'Pod/Classes/**/*.h'
  # s.frameworks = 'UIKit', 'MapKit'
  # s.dependency 'AFNetworking', '~> 2.3'
  
  s.dependency 'CNLiveTripartiteManagement/QMUIKit'
  s.dependency 'CNLiveTripartiteManagement/SDWebImage'
  s.dependency 'CNLiveTripartiteManagement/Masonry'
  s.dependency 'CNLiveTripartiteManagement/MJExtension'
  s.dependency 'CNLiveTripartiteManagement/PGDatePicker'
  s.dependency 'JXCategoryView'
  
  # 服务层
  s.dependency 'CNLiveServices'
  
  # 基类
  s.dependency 'CNLiveCommonClass'
  
  # 环境
  s.dependency 'CNLiveEnvironment'
  
  # 类别
  s.dependency 'CNLiveCategory'
  
  # 管理类
  s.dependency 'CNLiveManager'
  
  # 用户信息本地化
  s.dependency 'CNLiveUserManagement'
  
  #
  s.dependency 'CNLiveCustomUI'
  
  # 自定义控件
  s.dependency 'CNLiveCustomControl'
  
  s.static_framework = true
  
end
