import CallKit
import Flutter
import UIKit
import flutter_callkit_incoming
import flutter_local_notifications
import workmanager_apple

@main
@objc class AppDelegate: FlutterAppDelegate, PKPushRegistryDelegate, CallkitIncomingAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    FlutterLocalNotificationsPlugin.setPluginRegistrantCallback { (registry) in
      GeneratedPluginRegistrant.register(with: registry)
    }

    let mainQueue = DispatchQueue.main
    let voipRegistry: PKPushRegistry = PKPushRegistry(queue: mainQueue)
    voipRegistry.delegate = self
    voipRegistry.desiredPushTypes = [PKPushType.voIP]

    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
    }

    // WorkmanagerPlugin.registerBGProcessingTask(
    //   withIdentifier: "com.mutafit.processing_task"
    // )
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  // Handle updated push credentials
  func pushRegistry(
    _ registry: PKPushRegistry, didUpdate credentials: PKPushCredentials, for type: PKPushType
  ) {
    print(credentials.token)
    let deviceToken = credentials.token.map { String(format: "%02x", $0) }.joined()
    print(deviceToken)
    //Save deviceToken to your server
    SwiftFlutterCallkitIncomingPlugin.sharedInstance?.setDevicePushTokenVoIP(deviceToken)
  }

  func pushRegistry(_ registry: PKPushRegistry, didInvalidatePushTokenFor type: PKPushType) {
    print("didInvalidatePushTokenFor")
    SwiftFlutterCallkitIncomingPlugin.sharedInstance?.setDevicePushTokenVoIP("")
  }

  // Handle incoming pushes
  func pushRegistry(
    _ registry: PKPushRegistry, didReceiveIncomingPushWith payload: PKPushPayload,
    for type: PKPushType, completion: @escaping () -> Void
  ) {
    print("didReceiveIncomingPushWith")
    print(payload)

    guard type == .voIP else { return }

    let id = payload.dictionaryPayload["callId"] as? String ?? ""
    let nameCaller = payload.dictionaryPayload["caller"]["firstName"] as? String ?? ""
    let handle = payload.dictionaryPayload["caller"]["firstName"] as? String ?? ""
    let isVideo = payload.dictionaryPayload["callType"] as? String == "video"

    let data = flutter_callkit_incoming.Data(
      id: id, nameCaller: nameCaller, handle: handle, type: isVideo ? 1 : 0)
    //set more data
    data.extra = payload.dictionaryPayload
    data.appName = "Muta Fit"
    SwiftFlutterCallkitIncomingPlugin.sharedInstance?.showCallkitIncoming(data, fromPushKit: true) {
      completion()
    }
  }

  func onAccept(_ call: Call, _ action: CXAnswerCallAction) {
    let json = ["action": "ACCEPT", "data": call.data.toJSON()] as [String: Any]
    print("LOG: onAccept")

    if let jsonData = try? JSONSerialization.data(withJSONObject: data),
      let jsonString = String(data: jsonData, encoding: .utf8)
    {
      UserDefaults.standard.set(jsonString, forKey: "last_call_data")
    }

    self.performRequest(parameters: json) { result in
      switch result {
      case .success(let data):
        print("Received data: \(data)")
        //Make sure call action.fulfill() when you are done(connected WebRTC - Start counting seconds)
        action.fulfill()

      case .failure(let error):
        print("Error: \(error.localizedDescription)")
      }
    }
  }

  func onDecline(_ call: Call, _ action: CXEndCallAction) {
    let json = ["action": "DECLINE", "data": call.data.toJSON()] as [String: Any]
    print("LOG: onDecline")
    self.performRequest(parameters: json) { result in
      switch result {
      case .success(let data):
        print("Received data: \(data)")
        //Make sure call action.fulfill() when you are done
        action.fulfill()

      case .failure(let error):
        print("Error: \(error.localizedDescription)")
      }
    }
  }

  func onTimeOut(_ call: Call) {
    let json = ["action": "TIMEOUT", "data": call.data.toJSON()] as [String: Any]
    print("LOG: onTimeOut")
    self.performRequest(parameters: json) { result in
      switch result {
      case .success(let data):
        print("Received data: \(data)")

      case .failure(let error):
        print("Error: \(error.localizedDescription)")
      }
    }
  }
}
