# td_remote_config

Official Thinking RemoteConfig Flutter plugin. Used to get remote config data from Thinking Analytics.

## iOS 原生依赖

插件支持 Swift Package Manager 和 CocoaPods。两种方式共用同一份 Objective-C 桥接代码，均依赖 `TDRemoteConfig 1.3.4`。原生 SDK 会引入 `ThinkingSDK 3.6.3` 和 `ThinkingDataCore 1.3.9`。请确保宿主应用只通过一种方式链接这些库。

### 本地联调

插件依赖 `thinking_analytics 3.4.0`，与远程配置共用 `ThinkingSDK 3.6.3`。示例默认使用已发布的采集插件。需要联调本地源码时，将本仓库与 `flutter-sdk` 同级放置，在 `example/pubspec_overrides.yaml` 中添加以下配置。

```yaml
dependency_overrides:
  thinking_analytics:
    path: ../../flutter-sdk
```

### Swift Package Manager

[Package.swift](ios/td_remote_config/Package.swift) 使用 Swift tools 5.10，支持 iOS 12 及以上。示例工程使用 Flutter 3.44.8 和 iOS 13 及以上。启用 Flutter 的 SwiftPM 支持后，在 `example/` 执行 `flutter pub get` 和 `flutter run -d <真机 ID>`。Flutter 会自动注册插件，无需手动添加原生包。宿主的 Other Linker Flags 应保留 `$(inherited) -ObjC`。

旧工程迁移时，请移除 Podfile 中手动添加的 `TDRemoteConfig`，并检查其他 Pod 是否仍会引入同一原生库。

### CocoaPods

使用 CocoaPods 的宿主可继续通过 [podspec](ios/td_remote_config.podspec) 集成。在宿主的 `ios/Podfile` 中保留已有源，添加以下源后执行 `pod install --repo-update`。

```ruby
source 'https://github.com/ThinkingDataAnalytics/ThinkingDataSpecs.git'
source 'https://cdn.cocoapods.org/'
```

