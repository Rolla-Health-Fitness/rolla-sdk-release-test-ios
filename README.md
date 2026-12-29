# Rolla SDK — iOS

iOS distribution repository for the Rolla Flutter SDK. Contains artifacts for integrating Rolla into native iOS apps.

**Latest version:** `0.2.6-test.394`

---

## Installation

Use Swift Package Manager or CocoaPods, not both.

### Swift Package Manager

1. In Xcode, choose **File > Add Package Dependencies...**
2. Enter `https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios.git`
3. Set the dependency rule to **Exact Version** `0.2.6-test.394`
4. Add the `RollaSDK` library to your app target

### CocoaPods

Add the Rolla SDK specs repository and dependency to your `Podfile`:

```ruby
platform :ios, '15.0'

source 'https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios.git'
source 'https://cdn.cocoapods.org/'

target 'YourApp' do
  use_frameworks!
  pod 'RollaSDK', '0.2.6-test.394'
end
```

Then run `pod install`.

> **Important:** Always open your project using the `.xcworkspace` file, not `.xcodeproj`.

#### Disable User Script Sandboxing

CocoaPods requires `ENABLE_USER_SCRIPT_SANDBOXING` set to **No** in your target's Build Settings. Search for "User Script Sandboxing" under Build Options and set it to "No".

---

For detailed integration instructions see the [iOS Integration Guide](https://github.com/Rolla-Health-Fitness/rolla-sdk-documentation/tree/dev/ios).
