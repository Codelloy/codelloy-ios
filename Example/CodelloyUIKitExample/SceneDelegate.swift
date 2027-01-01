import CodelloySDK
import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    private let viewController = ViewController()

    func scene(
        _ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else { return }
        window = UIWindow(windowScene: windowScene)
        window?.rootViewController = viewController
        window?.makeKeyAndVisible()

        Codelloy.onLink { [weak self] link in
            self?.viewController.open(link.url, source: link.isDeferred ? "Deferred link" : "Direct link")
        }

        // When a link starts the app, iOS gives it here and does not call the two methods below.
        self.scene(scene, openURLContexts: connectionOptions.urlContexts)
        for userActivity in connectionOptions.userActivities {
            self.scene(scene, continue: userActivity)
        }
    }

    func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
        for context in URLContexts {
            // handleLink returns false for a URL with your own scheme. Your app opens it.
            if !Codelloy.handleLink(context.url), context.url.scheme == "codelloyexample" {
                viewController.open(context.url.absoluteString, source: "Custom scheme")
            }
        }
    }

    func scene(_ scene: UIScene, continue userActivity: NSUserActivity) {
        _ = Codelloy.handleLink(userActivity)
    }
}
