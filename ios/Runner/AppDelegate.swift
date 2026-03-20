import AVFAudio
import CallKit
import Flutter
import Foundation
import PushKit
import UIKit
import flutter_callkit_incoming
import flutter_local_notifications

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
    defer { completion() }  // ensure completion is always called

    guard type == .voIP else { return }

    let dict = payload.dictionaryPayload
    let id = dict["callId"] as? String ?? dict["_id"] as? String ?? ""
    let caller = dict["caller"] as? [String: Any]
    let nameCaller = caller?["firstName"] as? String ?? ""
    let handle = caller?["firstName"] as? String ?? ""
    let isVideo = (dict["callType"] as? String) == "video"
    let channelId = dict["channelId"] as? String ?? ""
    let jwtToken = dict["jwtToken"] as? String?

    let data = flutter_callkit_incoming.Data(
      id: id, nameCaller: nameCaller, handle: handle, type: isVideo ? 1 : 0)
    data.extra = dict as NSDictionary
    data.appName = "Muta Fit"

    SwiftFlutterCallkitIncomingPlugin.sharedInstance?.showCallkitIncoming(data, fromPushKit: true) {
      if let token = jwtToken, !channelId.isEmpty {
        Task {
          await self.updateCallStatus(channeldId: channelId, status: .rejected, token: token!)
        }
      }
      // completion will be called by defer at method end
    }
  }

  func onAccept(_ call: Call, _ action: CXAnswerCallAction) {
    let data = call.data.extra
    if JSONSerialization.isValidJSONObject(data) {
      if let jsonData = try? JSONSerialization.data(withJSONObject: data),
        let jsonString = String(data: jsonData, encoding: .utf8)
      {
        UserDefaults.standard.set(jsonString, forKey: "last_call_data")
      }
    }
  }

  func onDecline(_ call: Call, _ action: CXEndCallAction) {
    let data = call.data.extra
    if let channelId = data["channelId"] as? String,
      let token = data["jwtToken"] as? String?
    {
      Task {
        await self.updateCallStatus(channelId: channelId, status: .rejected, token: token!)
      }
    } else {
      print("onDecline: missing channelId or token")
    }
  }

  func onEnd(_ call: Call, _ action: CXEndCallAction) {}

  func onTimeOut(_ call: Call) {
    let data = call.data.extra
    if let channelId = data["channelId"] as? String,
      let token = data["jwtToken"] as? String
    {
      Task {
        await self.updateCallStatus(channelId: channelId, status: .missed, token: token)
      }
    } else {
      print("onTimeOut: missing channelId or token")
    }
  }

  func updateCallStatus(channelId: String, status: CallStatus, token: String) async {
    let statusValue: String
    switch status {
    case .answered: statusValue = "answered"
    case .ringing: statusValue = "ringing"
    case .rejected: statusValue = "rejected"
    case .missed: statusValue = "missed"
    case .ended: statusValue = "ended"
    }

    let body: [String: Any] = [
      "channelId": channelId,
      "status": statusValue,
    ]

    guard let url = URL(string: CallEndpoint.updateCallStatus) else {
      print("Bad url")
      return
    }

    var request = URLRequest(url: url)
    request.httpMethod = "POST"
    request.setValue("application/json", forHTTPHeaderField: "Content-Type")
    request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
    do {
      request.httpBody = try JSONSerialization.data(withJSONObject: body)
      let (responseData, response) = try await URLSession.shared.data(for: request)
      if let httpResponse = response as? HTTPURLResponse,
        (200...299).contains(httpResponse.statusCode)
      {
        if let json = try? JSONSerialization.jsonObject(with: responseData) {
          print("updateCallStatus success: \(json)")
        }
      } else {
        let code = (response as? HTTPURLResponse)?.statusCode ?? -1
        print("Bad response with status code \(code)")
      }
    } catch {
      print("updateCallStatus error: \(error)")
    }
  }

  func didActivateAudioSession(_ audioSession: AVAudioSession) {}

  // Func Callback Toggle Audio Session
  func didDeactivateAudioSession(_ audioSession: AVAudioSession) {}
}

// MARK: - Enums (adjust cases to your domain)
enum CallType: String, Codable {
  case audio, video
}

enum CallStatus: String, Codable {
  case answered
  case ringing
  case rejected
  case missed
  case ended
}

struct CallEndpoint {
  static let updateCallStatus = "https://muta-app-backend.onrender.com/api/calls/update-status"
}
