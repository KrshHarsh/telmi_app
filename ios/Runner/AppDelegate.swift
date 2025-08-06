import Flutter
import WatchConnectivity

@UIApplicationMain
class AppDelegate: FlutterAppDelegate {
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        let controller: FlutterViewController = window?.rootViewController as! FlutterViewController
        let channel = FlutterMethodChannel(
            name: "com.yourcompany.watchapp/channel",
            binaryMessenger: controller.binaryMessenger
        )

        channel.setMethodCallHandler { call, result in
            if call.method == "sendToWatch" {
                if let args = call.arguments as? [String: Any],
                   let message = args["message"] as? String {
                    // Send to Apple Watch
                    if WCSession.default.isReachable {
                        WCSession.default.sendMessage(["message": message], replyHandler: nil)
                    }
                }
            }
        }

        GeneratedPluginRegistrant.register(with: self)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
}
