package com.mutafit.app

import io.flutter.embedding.android.FlutterFragmentActivity
import android.os.Bundle
import com.hiennv.flutter_callkit_incoming.CallkitEventCallback
import com.hiennv.flutter_callkit_incoming.FlutterCallkitIncomingPlugin
import okhttp3.OkHttpClient
import okhttp3.Request
import okhttp3.RequestBody.Companion.toRequestBody
import okhttp3.MediaType.Companion.toMediaType


class MainActivity: FlutterFragmentActivity(){
    private var callkitEventCallback = object: CallkitEventCallback{
        override fun onCallEvent(event: CallkitEventCallback.CallEvent, callData: Bundle) {
            when (event) {
                CallkitEventCallback.CallEvent.ACCEPT -> {
                    // Do something with answer
                }
                CallkitEventCallback.CallEvent.DECLINE -> {
                    // Do something with decline
                }
                else -> {
                    // Handle other cases
                }
            }
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        FlutterCallkitIncomingPlugin.registerEventCallback(callkitEventCallback)
    }

    override fun onDestroy() {
        FlutterCallkitIncomingPlugin.unregisterEventCallback(callkitEventCallback)
        super.onDestroy()
    }

    suspend fun updateCallStatus(channelId: String, status: CallStatus): Any {
    val statusValue = when (status) {
        CallStatus.ANSWERED -> "answered"
        CallStatus.RINGING -> "ringing"
        CallStatus.REJECTED -> "rejected"
        CallStatus.MISSED -> "missed"
        CallStatus.ENDED -> "ended"
    }

    val json = """
        {
            "channelId": "$channelId",
            "status": "$statusValue"
        }
    """.trimIndent()

    val client = OkHttpClient()
    val requestBody = json.toRequestBody("application/json".toMediaType())
    val request = Request.Builder()
        .url(CallEndpoint.UPDATE_CALL_STATUS)
        .post(requestBody)
        .build()

    client.newCall(request).execute().use { response ->
        if (!response.isSuccessful) {
            println("Unexpected code $response")
        }
        return response.body?.string() ?: ""
    }
}
}


enum class CallStatus(val value: String) {
    ANSWERED("answered"),
    RINGING("ringing"),
    REJECTED("rejected"),
    MISSED("missed"),
    ENDED("ended");

    companion object {
        fun fromValue(value: String?): CallStatus? {
            return entries.firstOrNull { it.value.equals(value, ignoreCase = true) }
        }
    }
}


object CallEndpoint {
    const val UPDATE_CALL_STATUS = "https://yourapi.com/call/update-status"
}


