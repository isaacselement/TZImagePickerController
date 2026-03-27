Pod::Spec.new do |s|
  s.name         = "TZImagePickerController-Binary"
  s.version      = "3.8.12"
  s.summary      = "A clone of UIImagePickerController, support picking multiple photos、original photo and video (Binary)"
  s.homepage     = "https://github.com/banchichen/TZImagePickerController"
  s.license      = "MIT"
  s.author       = { "banchichen" => "tanzhenios@foxmail.com" }
  s.platform     = :ios
  s.ios.deployment_target = "10.0"
  s.source       = { :git => "https://github.com/banchichen/TZImagePickerController.git", :tag => "#{s.version}" }
  s.requires_arc = true

  s.vendored_frameworks = "Products/XCFrameworks/TZImagePickerController.xcframework"
  s.frameworks   = "Photos", "PhotosUI"

  s.resource_bundles = {
    'TZImagePickerControllerPrivacy' => ['TZImagePickerControllerFramework/PrivacyInfo.xcprivacy']
  }
end
