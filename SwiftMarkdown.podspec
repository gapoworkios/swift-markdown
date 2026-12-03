Pod::Spec.new do |s|
  s.name         = 'SwiftMarkdown'
  s.version      = '0.9.0'
  s.summary      = 'swift-markdown (with swift-cmark and CAtomic) packaged for CocoaPods.'
  s.homepage     = 'https://github.com/swiftlang/swift-markdown'
  s.license      = { :type => 'Apache-2.0', :file => 'LICENSE.txt' }
  s.author       = 'Apple Inc. and the Swift project authors'
  s.source       = { :git => 'https://github.com/gapoworkios/swift-markdown.git', :tag => "#{s.version}-pod.3", :submodules => true }

  s.module_name  = 'Markdown'
  s.swift_version = '5.0'
  s.ios.deployment_target = '15.0'

  s.source_files = [
    'Sources/Markdown/**/*.swift',
    'Sources/CAtomic/CAtomic.c',
    'Sources/CAtomic/include/CAtomic.h',
    'Vendor/swift-cmark/src/*.c',
    'Vendor/swift-cmark/src/include/*.h',
    'Vendor/swift-cmark/extensions/*.c',
    'Vendor/swift-cmark/extensions/include/*.h',
  ]
  s.public_header_files = [
    'Sources/CAtomic/include/CAtomic.h',
    'Vendor/swift-cmark/src/include/*.h',
    'Vendor/swift-cmark/extensions/include/cmark-gfm-core-extensions.h',
  ]
  # Private headers of the cmark extensions (table.h, tagfilter.h, ext_scanners.h, …) are found via
  # HEADER_SEARCH_PATHS, not source_files (listing them there breaks the build, see Docs). They must
  # still be kept, or `pod install` deletes every file not matched by the spec.
  s.preserve_paths = [
    'Vendor/swift-cmark/src/*.inc',
    'Vendor/swift-cmark/extensions/*.h',
  ]
  s.pod_target_xcconfig = {
    'HEADER_SEARCH_PATHS' => '$(inherited) "$(PODS_TARGET_SRCROOT)/Vendor/swift-cmark/src" "$(PODS_TARGET_SRCROOT)/Vendor/swift-cmark/extensions"',
  }
end
