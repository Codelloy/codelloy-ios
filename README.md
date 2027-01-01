# codelloy-ios

The Codelloy iOS SDK for deep links and deferred deep linking, as a Swift package. It needs iOS 15 or later and Xcode 26 or later.

## Install

In Xcode, select File > Add Package Dependencies. Enter `https://github.com/Codelloy/codelloy-ios` and add the product `CodelloySDK` to your app target.

In a `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/Codelloy/codelloy-ios", from: "0.1.0")
],
targets: [
    .target(name: "YourApp", dependencies: [.product(name: "CodelloySDK", package: "codelloy-ios")])
]
```

## Set up

```swift
import CodelloySDK
import SwiftUI

@main
struct YourApp: App {
    init() {
        Codelloy.configure(CodelloyConfig(key: "<your pk_live_ or pk_test_ key>"))
        Codelloy.onLink { link in
            // Route the app here. link.url is the deep link, for example shop://product/42.
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .onOpenURL { url in
                    // Not a Codelloy link, for example shop://product/42. Your app opens it.
                    if !Codelloy.handleLink(url), url.scheme == "shop" { /* open url in your app */ }
                }
                .onContinueUserActivity(NSUserActivityTypeBrowsingWeb) { activity in _ = Codelloy.handleLink(activity) }
        }
    }
}
```

`handleLink` returns `true` for a link on a link domain of your organisation, and the SDK gives the link to `onLink`. It returns `false` for each other URL, for example one with your own scheme such as `shop://product/42`, and the app handles that URL itself. When your app is installed, a link on the shared Codelloy host opens it through your scheme: `handleLink` returns `false` and `onLink` does not get it, so open it in `onOpenURL`, as above. At the very first launch, `handleLink` returns `false` until the SDK has the list of link domains. Register the scheme under **URL Types** on the **Info** tab of the app target, or as `CFBundleURLTypes` in `Info.plist`.

## Universal Links

Add the Associated Domains capability to the app target, with one entry for each link domain:

```
applinks:links.example.com
```

Replace `links.example.com` with your link domain. A link that you type in the Safari address bar does not open the app. Tap the link in Notes or Messages to test it.

## Docs

https://codelloy.com/docs/sdks

## License

The Codelloy SDK for iOS is free to use under the [Codelloy SDK License](https://codelloy.com/sdk-license). The full text is in [LICENSE](LICENSE).
