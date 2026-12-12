## Production Android bundle on CI

In the Codemagic Workflow Editor, add this **Pre-build** script on a macOS
runner. The normal build step will use the JDK selected by Flutter.

```bash
#!/usr/bin/env bash
set -e

JAVA_HOME=$(/usr/libexec/java_home -F -v 17)
export JAVA_HOME
"$JAVA_HOME/bin/java" -version
flutter config --jdk-dir="$JAVA_HOME"
```

For a workflow defined in `codemagic.yaml`, set `environment.java: 17` on
the Android workflow and run `flutter config --jdk-dir="$JAVA_HOME"`
before the bundle build.

After configuring JDK 17, add these lines to the same pre-build step. The
app compiles against API 37, which the SDK Manager distributes as
`platforms;android-37.0`.

```bash
"$ANDROID_SDK_ROOT/cmdline-tools/latest/bin/sdkmanager" \
  --sdk_root="$ANDROID_SDK_ROOT" --install "platforms;android-37.0"
test -f "$ANDROID_SDK_ROOT/platforms/android-37.0/android.jar"
```

Once setup is complete, the release job can run
`flutter build appbundle --flavor prod --dart-define-from-file=env/prod.json`.

Production checklist
[] configure google console for prod app
