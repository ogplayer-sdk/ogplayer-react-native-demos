import UIKit
import OgplayerReactNative

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

  // Portrait everywhere except OGPlayer fullscreen (native-demos parity).
  func application(
    _ application: UIApplication,
    supportedInterfaceOrientationsFor window: UIWindow?
  ) -> UIInterfaceOrientationMask {
    OGRNPlayerHost.interfaceOrientationMask
  }

  func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
  ) -> Bool {
    // React Native and the window start per scene (SceneDelegate): iOS 27
    // refuses to launch an app built with its SDK that has no scene lifecycle.
    true
  }
}
