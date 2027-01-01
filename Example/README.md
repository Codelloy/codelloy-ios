# Codelloy iOS examples

Two small apps that use the product `CodelloySDK` as your app does. Each one calls `configure` at launch, gives each URL to `handleLink`, opens each link in `onLink` and shows the last URL.

| Target | For | Code |
|---|---|---|
| `CodelloyExample` | Apps that use SwiftUI | `CodelloyExample/CodelloyExampleApp.swift` |
| `CodelloyUIKitExample` | Apps that use UIKit | `CodelloyUIKitExample/AppDelegate.swift` and `SceneDelegate.swift` |

## The SDK package

The project adds the SDK as your app does: in Xcode, File > Add Package Dependencies, the URL `https://github.com/Codelloy/codelloy-ios`, the rule "Up to Next Major Version" and the product `CodelloySDK`. Xcode downloads the released package. Before the first release, no version exists and Xcode cannot resolve the package. Use [unreleased code](#unreleased-code) until then.

## Your values

Git holds only placeholders. Copy the two example files and put your values in the copies, which git ignores. Both targets use them.

```sh
cp Example/Keys.swift.example Example/Keys.swift
cp Example/Local.xcconfig.example Example/Local.xcconfig
```

`Keys.swift` holds the SDK key of your organisation. The project does not build without this file. Use the test key (`pk_test_`) for a development build.

`Local.xcconfig` holds the build settings:

| Key | Value |
|---|---|
| `DEVELOPMENT_TEAM` | Your Apple Team ID |
| `PRODUCT_BUNDLE_IDENTIFIER` | The bundle ID that the `apple-app-site-association` file of your link domain lists |
| `EXAMPLE_LINK_DOMAIN` | Your link domain, for example `links.example.com`. See [Associated Domains](#associated-domains). |

Set the team, the bundle ID and the domain only in `Local.xcconfig`. Do not change them in the Signing & Capabilities tab of Xcode, because Xcode then writes them into files that git tracks.

## Associated Domains

`CodelloyExample.entitlements` lets a link on your link domain open the app. It holds `applinks:$(EXAMPLE_LINK_DOMAIN)`, and Xcode fills in the value from `Local.xcconfig`. Set only the domain, without `https://` and without a path:

```
EXAMPLE_LINK_DOMAIN = links.example.com
```

For a development build, you can add `?mode=developer`. iOS then gets the `apple-app-site-association` file from your domain and not from the Apple CDN. On the device, also turn on Settings > Developer > Associated Domains Development.

In your own app, add the Associated Domains capability and write the domain there, for example `applinks:links.example.com`.

## Custom URL scheme

`Info.plist` and `UIKit-Info.plist` register the scheme `codelloyexample`. `handleLink` returns `false` for a URL such as `codelloyexample://product/42`, and the app opens the URL itself. To test it, type the URL in Safari. In your own app, use your own scheme in `Info.plist` and in the code.

## Build

Open `Example/CodelloyExample.xcodeproj` in Xcode and run the scheme `CodelloyExample` or `CodelloyUIKitExample`. Both apps have the same bundle ID, so on a device one replaces the other. A link opens the app only in a build that is signed with your Team ID, because the `apple-app-site-association` file lists `<Team ID>.<bundle ID>`.

Simulator build without signing, here of the SwiftUI app:

```sh
cd Example
xcodebuild -scheme CodelloyExample -sdk iphonesimulator \
  -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO build
```

## Unreleased code

Only for work on the SDK itself. The workspace `Example/LocalSDK/CodelloyExample.xcworkspace` holds the same project and the local package `Example/LocalSDK/codelloy-ios`. Xcode uses the local package in place of the remote one, because both have the identity `codelloy-ios`. The project and the app code do not change.

1. Copy the zip of a release build of the iOS core into the local package. Git ignores the zip.

   ```sh
   cp <path of CodelloySDK-<version>.xcframework.zip> Example/LocalSDK/codelloy-ios/CodelloySDK.xcframework.zip
   ```

2. Close `CodelloyExample.xcodeproj` and open `Example/LocalSDK/CodelloyExample.xcworkspace`. For a build on the command line, add `-workspace LocalSDK/CodelloyExample.xcworkspace` to the `xcodebuild` command above.

To use the released package again, open `CodelloyExample.xcodeproj`.

### Local server

To use a local backend, replace the `configure` line of the app for your test. Do not commit this change. `Info.plist` and `UIKit-Info.plist` allow http on the local network.

```swift
let config = CodelloyConfig(key: Keys.codelloy)
config.baseURL = URL(string: "http://localhost:8080/link")!
Codelloy.configure(config)
```
