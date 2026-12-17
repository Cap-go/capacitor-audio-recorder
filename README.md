# Capacitor Audio Recorder Plugin: Record Audio on iOS, Android and Web

<a id="capgocapacitor-audio-recorder"></a>

Record audio from the microphone on iOS, Android and the web with one Capacitor API. Pause, resume, read the input level and save the clip when you are done. On Android and iOS, `format: 'aac'` keeps the recording playable even if the app crashes before a clean stop; Web ignores `format`. See the [crash-safe recording guide](https://capgo.app/docs/plugins/audio-recorder/getting-started/#crash-safe-recording-format-aac).

`@capgo/capacitor-audio-recorder` is a Capacitor plugin for iOS, Android and Web, usable in Ionic and plain Capacitor apps. It records from the microphone with AVFoundation on iOS, `MediaRecorder` on Android and the browser recorder on the web, for voice memos, voice messages and other audio capture.

<a href="https://capgo.app/?ref=plugin_audio_recorder"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-audio-recorder" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_audio_recorder">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_audio_recorder) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-audio-recorder` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-audio-recorder to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_audio_recorder) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_audio_recorder)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-audio-recorder/main/assets/github-social-preview.png" alt="@capgo/capacitor-audio-recorder for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Record**: `startRecording()`, `stopRecording()` and `cancelRecording()` to capture or discard a clip.
- **Crash-safe AAC**: set `format: 'aac'` on `startRecording` (Android and iOS) to write ADTS. The file stays readable up to the last complete frame after a crash, a force-quit, or a killed `mediaserver`. `'m4a'` stays the default. [Crash-safe recording guide](https://capgo.app/docs/plugins/audio-recorder/getting-started/#crash-safe-recording-format-aac).
- **Pause and resume**: `pauseRecording()` and `resumeRecording()` without starting a new file.
- **Input level**: `getCurrentAmplitude()` returns the microphone level from 0 to 1 for meters and waveforms.
- **Status and events**: `getRecordingStatus()` plus `recordingPaused`, `recordingStopped`, `recordingError`, and (iOS only) `recordingInterruptionBegan` / `recordingInterruptionEnded` listeners.
- **Permissions**: `checkPermissions()` and `requestPermissions()` for microphone access.
- **Platforms**: iOS, Android and Web. iOS uses AVFoundation, Android uses `MediaRecorder`, and web uses the browser recorder.

## Why Capacitor Audio Recorder?

The only **free** and **up-to-date** audio recording plugin for Capacitor:

- **Same JavaScript API** - Compatible interface with paid plugins
- **Full feature set** - Pause/resume, configurable bitrates, sample rates
- **Cross-platform** - iOS, Android, and Web support
- **Modern implementation** - Uses latest platform APIs
- **Event listeners** - Real-time recording status and error handling

Perfect for voice memo apps, audio messaging, podcast recording, and any app needing audio capture.

## Documentation

Read the full [Capacitor Audio Recorder plugin documentation](https://capgo.app/docs/plugins/audio-recorder/) on the Capgo docs, or start with the [Capacitor Audio Recorder getting started guide](https://capgo.app/docs/plugins/audio-recorder/getting-started/).

<a id="compatibility"></a>

## Capacitor version compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

Upgrading an existing app from v8? Read [Migrating from v8 to v9](#migrating-from-v8-to-v9) before you run the install command, because v9 needs Capacitor 9 installed in the same step.

<a id="install"></a>

## Install the Capacitor Audio Recorder plugin

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-audio-recorder` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-audio-recorder
npx cap sync
```

<a id="background-recording"></a>

## Background audio recording on iOS and Android

The plugin does not automatically put your app into a background-safe mode, you need to configure each platform so the process is allowed to keep running while the screen is locked.

- **iOS**: Enable the *Background Modes → Audio* capability in Xcode (or add `UIBackgroundModes` with an `audio` entry in `Info.plist`). With that flag enabled, `startRecording` will continue while the device is locked because the plugin already uses an `AVAudioSession` category that supports background capture.
- **Android**: Recording continues as long as the app process stays alive. For hour-long sessions you should move the recording work into a foreground service with an ongoing notification to prevent the OS from stopping the process. Add the required permissions, e.g.:

  ```xml
  <!-- android/app/src/main/AndroidManifest.xml -->
  <uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
  <uses-permission android:name="android.permission.FOREGROUND_SERVICE_MICROPHONE" />
  <uses-permission android:name="android.permission.WAKE_LOCK" />
  ```

  Then start a foreground service before calling `startRecording` (or trigger the recording inside that service). The plugin itself does not create the service for you, so you can use your preferred foreground-service implementation or a background-task helper plugin to start/stop it alongside the recording UI.

## Android file names

On Android, recordings are saved as `recording-yyyyMMdd-HHmmss-<uuid>.m4a` or `.aac`, matching the `format` you passed to `startRecording`. The UUID means two recordings started in the same second do not overwrite each other. Earlier versions used `recording-yyyyMMdd-HHmmss.m4a` (no UUID, always `.m4a`).

## Migrating from v8 to v9

v9 of `@capgo/capacitor-audio-recorder` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-audio-recorder@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Related & complementary Capgo plugins

- [`@capgo/capacitor-native-audio`](https://github.com/Cap-go/capacitor-native-audio) ([docs](https://capgo.app/docs/plugins/native-audio/)) — Native audio recording (start/pause/resume/stop, amplitude metering) across iOS, Android, and Web. Recording counterpart to `capacitor-native-audio` playback.

<!-- capgo-related-plugins:end -->

<a id="api"></a>

## Capacitor Audio Recorder plugin API

<docgen-index>

* [`startRecording(...)`](#startrecording)
* [`pauseRecording()`](#pauserecording)
* [`resumeRecording()`](#resumerecording)
* [`stopRecording()`](#stoprecording)
* [`cancelRecording()`](#cancelrecording)
* [`resetAudioSessionForPlayback()`](#resetaudiosessionforplayback)
* [`getRecordingStatus()`](#getrecordingstatus)
* [`getCurrentAmplitude()`](#getcurrentamplitude)
* [`checkPermissions()`](#checkpermissions)
* [`requestPermissions()`](#requestpermissions)
* [`addListener('recordingError', ...)`](#addlistenerrecordingerror-)
* [`addListener('recordingPaused', ...)`](#addlistenerrecordingpaused-)
* [`addListener('recordingStopped', ...)`](#addlistenerrecordingstopped-)
* [`addListener('recordingInterruptionBegan', ...)`](#addlistenerrecordinginterruptionbegan-)
* [`addListener('recordingInterruptionEnded', ...)`](#addlistenerrecordinginterruptionended-)
* [`removeAllListeners()`](#removealllisteners)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)
* [Type Aliases](#type-aliases)
* [Enums](#enums)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor plugin contract for recording audio.

### startRecording(...)

```typescript
startRecording(options?: StartRecordingOptions | undefined) => Promise<void>
```

Start recording audio using the device microphone.

| Param         | Type                                                                    | Description                      |
| ------------- | ----------------------------------------------------------------------- | -------------------------------- |
| **`options`** | <code><a href="#startrecordingoptions">StartRecordingOptions</a></code> | Recording configuration options. |

**Since:** 1.0.0

--------------------


### pauseRecording()

```typescript
pauseRecording() => Promise<void>
```

Pause the ongoing recording. Only available on Android (API 24+), iOS, and Web.

**Since:** 1.0.0

--------------------


### resumeRecording()

```typescript
resumeRecording() => Promise<void>
```

Resume a previously paused recording.

**Since:** 1.0.0

--------------------


### stopRecording()

```typescript
stopRecording() => Promise<StopRecordingResult>
```

Stop the current recording and persist the recorded audio.

On Android, when the recorder cannot stop cleanly, the call is rejected and the recording file
is kept on disk; the rejection's `data.uri` points to it and `data.duration` reports elapsed
time. On iOS, when the segments of an interrupted recording cannot be joined but a fallback
segment exists, the call resolves with `mergeFailed` and `segments`. When finalization fails
with no fallback segment, the call is rejected; segment files remain on disk.

**Returns:** <code>Promise&lt;<a href="#stoprecordingresult">StopRecordingResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### cancelRecording()

```typescript
cancelRecording() => Promise<void>
```

Cancel the current recording and discard any captured audio.

**Since:** 1.0.0

--------------------


### resetAudioSessionForPlayback()

```typescript
resetAudioSessionForPlayback() => Promise<void>
```

Reset the iOS audio session to `.playback` for normal-volume playback of
recorded audio in the same app process (for example via an HTML audio
element). No-op on Android and Web.

**Since:** 8.2.10

--------------------


### getRecordingStatus()

```typescript
getRecordingStatus() => Promise<GetRecordingStatusResult>
```

Retrieve the current recording status.

**Returns:** <code>Promise&lt;<a href="#getrecordingstatusresult">GetRecordingStatusResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### getCurrentAmplitude()

```typescript
getCurrentAmplitude() => Promise<GetCurrentAmplitudeResult>
```

Retrieve the current input amplitude (microphone level) as a normalized
number in the `[0, 1]` range.

Intended for driving live visualizations such as VU meters or waveforms
while recording. Returns `0` when no recording is active. Designed for
UI-rate polling: a 60 to 100 ms interval is a good starting point for a
waveform. Avoid calling it in a tight loop; each call crosses the
JS/native bridge.

**Returns:** <code>Promise&lt;<a href="#getcurrentamplituderesult">GetCurrentAmplitudeResult</a>&gt;</code>

**Since:** 8.1.0

--------------------


### checkPermissions()

```typescript
checkPermissions() => Promise<PermissionStatus>
```

Return the current permission state for accessing the microphone.

**Returns:** <code>Promise&lt;<a href="#permissionstatus">PermissionStatus</a>&gt;</code>

**Since:** 1.0.0

--------------------


### requestPermissions()

```typescript
requestPermissions() => Promise<PermissionStatus>
```

Request permission to access the microphone.

**Returns:** <code>Promise&lt;<a href="#permissionstatus">PermissionStatus</a>&gt;</code>

**Since:** 1.0.0

--------------------


### addListener('recordingError', ...)

```typescript
addListener(eventName: 'recordingError', listenerFunc: (event: RecordingErrorEvent) => void) => Promise<PluginListenerHandle>
```

Listen for recording errors.

| Param              | Type                                                                                    |
| ------------------ | --------------------------------------------------------------------------------------- |
| **`eventName`**    | <code>'recordingError'</code>                                                           |
| **`listenerFunc`** | <code>(event: <a href="#recordingerrorevent">RecordingErrorEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

**Since:** 1.0.0

--------------------


### addListener('recordingPaused', ...)

```typescript
addListener(eventName: 'recordingPaused', listenerFunc: () => void) => Promise<PluginListenerHandle>
```

Listen for pause events emitted when a recording is paused.

| Param              | Type                           |
| ------------------ | ------------------------------ |
| **`eventName`**    | <code>'recordingPaused'</code> |
| **`listenerFunc`** | <code>() =&gt; void</code>     |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

**Since:** 1.0.0

--------------------


### addListener('recordingStopped', ...)

```typescript
addListener(eventName: 'recordingStopped', listenerFunc: (event: RecordingStoppedEvent) => void) => Promise<PluginListenerHandle>
```

Listen for recording completion events.

| Param              | Type                                                                                    |
| ------------------ | --------------------------------------------------------------------------------------- |
| **`eventName`**    | <code>'recordingStopped'</code>                                                         |
| **`listenerFunc`** | <code>(event: <a href="#stoprecordingresult">StopRecordingResult</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

**Since:** 1.0.0

--------------------


### addListener('recordingInterruptionBegan', ...)

```typescript
addListener(eventName: 'recordingInterruptionBegan', listenerFunc: () => void) => Promise<PluginListenerHandle>
```

Listen for the start of an audio session interruption while recording.

Only emitted on iOS when the system pauses or archives the active recording
(for example when a phone call begins).

| Param              | Type                                      |
| ------------------ | ----------------------------------------- |
| **`eventName`**    | <code>'recordingInterruptionBegan'</code> |
| **`listenerFunc`** | <code>() =&gt; void</code>                |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

**Since:** 8.2.0

--------------------


### addListener('recordingInterruptionEnded', ...)

```typescript
addListener(eventName: 'recordingInterruptionEnded', listenerFunc: (event: RecordingInterruptionEndedEvent) => void) => Promise<PluginListenerHandle>
```

Listen for the end of an audio session interruption while recording.

Only emitted on iOS. Usually follows `recordingInterruptionBegan`, but may
also fire after a recorder failure without a prior began event, with
`shouldResume` set to `false`.

| Param              | Type                                                                                                            |
| ------------------ | --------------------------------------------------------------------------------------------------------------- |
| **`eventName`**    | <code>'recordingInterruptionEnded'</code>                                                                       |
| **`listenerFunc`** | <code>(event: <a href="#recordinginterruptionendedevent">RecordingInterruptionEndedEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

**Since:** 8.2.0

--------------------


### removeAllListeners()

```typescript
removeAllListeners() => Promise<void>
```

Remove all registered listeners.

**Since:** 1.0.0

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 1.0.0

--------------------


### Interfaces


#### StartRecordingOptions

Options accepted by {@link CapacitorAudioRecorderPlugin.startRecording}.

| Prop                              | Type                                                          | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  | Default            | Since  |
| --------------------------------- | ------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------ | ------ |
| **`audioSessionCategoryOptions`** | <code>AudioSessionCategoryOption[]</code>                     | The audio session category options for recording. Only available on iOS.                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |                    | 1.0.0  |
| **`audioSessionMode`**            | <code><a href="#audiosessionmode">AudioSessionMode</a></code> | The audio session mode for recording. Only available on iOS.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |                    | 1.0.0  |
| **`bitRate`**                     | <code>number</code>                                           | The audio bit rate in bytes per second. Only available on Android and iOS.                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |                    | 1.0.0  |
| **`sampleRate`**                  | <code>number</code>                                           | The audio sample rate in Hz. Only available on Android and iOS.                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |                    | 1.0.0  |
| **`resetToPlaybackOnStop`**       | <code>boolean</code>                                          | When `true`, reset the iOS `AVAudioSession` category to `.playback` when recording stops or is canceled. This avoids quiet in-app playback of the just-recorded file while the session is still configured for `.playAndRecord`. Only available on iOS.                                                                                                                                                                                                                                                                                      |                    | 8.2.10 |
| **`format`**                      | <code><a href="#recordingformat">RecordingFormat</a></code>   | The container the recording is written in. Only available on Android and iOS. - `'m4a'`: MPEG-4 (AAC in an `.m4a` file). Its index is written when the recording stops, so a recording that ends in a crash, a force-quit or an empty battery is unreadable. - `'aac'`: ADTS (AAC in an `.aac` file), a stream of self-contained frames. A recording that ends badly stays readable up to its last frame, and on iOS the segments of an interrupted recording are joined by copying complete frames only when it stops, without re-encoding. | <code>'m4a'</code> | 8.4.0  |


#### StopRecordingResult

Result returned by {@link CapacitorAudioRecorderPlugin.stopRecording}.

| Prop              | Type                  | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    | Since |
| ----------------- | --------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----- |
| **`blob`**        | <code>Blob</code>     | The recorded audio as a Blob. Only available on Web.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           | 1.0.0 |
| **`duration`**    | <code>number</code>   | The duration of the recording in milliseconds.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 | 1.0.0 |
| **`uri`**         | <code>string</code>   | The URI pointing to the recorded file. Only available on Android and iOS. On Android the file is named `recording-yyyyMMdd-HHmmss-&lt;uuid&gt;.m4a` or `recording-yyyyMMdd-HHmmss-&lt;uuid&gt;.aac`, matching `format`. The UUID keeps two recordings started in the same second from overwriting each other. Earlier versions used `recording-yyyyMMdd-HHmmss.m4a` with no UUID and always the `.m4a` extension.                                                                                                                              | 1.0.0 |
| **`mergeFailed`** | <code>boolean</code>  | `true` when the segments of an interrupted recording could not be joined. `uri` then points to the longest segment (or, when no segment has a readable duration, the largest file), and `segments` lists all of them. Only available on iOS.                                                                                                                                                                                                                                                                                                   | 8.4.0 |
| **`segments`**    | <code>string[]</code> | The URIs of every segment of the recording, in recording order, when `mergeFailed` is `true`. They stay on disk so you can recover them. For `format: 'aac'`, a segment can end with an incomplete ADTS frame; do not concatenate the raw files blindly. Copy only complete frames from each segment (the same way the plugin joins them), or upload each segment separately and stitch them on the server. For `format: 'm4a'`, the segments cannot be joined by concatenation; remux them or stitch them server-side. Only available on iOS. | 8.4.0 |


#### GetRecordingStatusResult

Result returned by {@link CapacitorAudioRecorderPlugin.getRecordingStatus}.

| Prop         | Type                                                        | Description                   | Since |
| ------------ | ----------------------------------------------------------- | ----------------------------- | ----- |
| **`status`** | <code><a href="#recordingstatus">RecordingStatus</a></code> | The current recording status. | 1.0.0 |


#### GetCurrentAmplitudeResult

Result returned by {@link CapacitorAudioRecorderPlugin.getCurrentAmplitude}.

| Prop        | Type                | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               | Since |
| ----------- | ------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----- |
| **`value`** | <code>number</code> | The current input amplitude normalized to the `[0, 1]` range, where `0` represents silence and `1` represents the maximum level the platform can report. The value is `0` when no recording is active. Note: the source signal differs between platforms: Android reports the peak sample amplitude since the last call, iOS reports the average power in dB converted to linear, and Web reports the RMS of the latest frame. Consumers that need cross-platform parity may want to apply a per-platform scaling curve. | 8.1.0 |


#### PermissionStatus

Permission information returned by {@link CapacitorAudioRecorderPlugin.checkPermissions}
and {@link CapacitorAudioRecorderPlugin.requestPermissions}.

| Prop              | Type                                                        | Description                               | Since |
| ----------------- | ----------------------------------------------------------- | ----------------------------------------- | ----- |
| **`recordAudio`** | <code><a href="#permissionstate">PermissionState</a></code> | The permission state for audio recording. | 1.0.0 |


#### PluginListenerHandle

| Prop         | Type                                      |
| ------------ | ----------------------------------------- |
| **`remove`** | <code>() =&gt; Promise&lt;void&gt;</code> |


#### RecordingErrorEvent

Event emitted when an error occurs during recording.

| Prop          | Type                | Description                                                                                                                                                               | Since |
| ------------- | ------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----- |
| **`message`** | <code>string</code> | The error message.                                                                                                                                                        | 1.0.0 |
| **`uri`**     | <code>string</code> | URI of the most recently preserved segment when the error occurred. Emitted on iOS. The segment may be partial. May be an empty string when no segment was preserved yet. | 8.2.0 |


#### RecordingInterruptionEndedEvent

Event emitted when an audio session interruption ends on iOS (for example after a phone call).

| Prop               | Type                 | Description                                                  | Since |
| ------------------ | -------------------- | ------------------------------------------------------------ | ----- |
| **`shouldResume`** | <code>boolean</code> | Whether the plugin resumed recording after the interruption. | 8.2.0 |


### Type Aliases


#### RecordingFormat

The container of a recording; see <a href="#startrecordingoptions">`StartRecordingOptions.format`</a>.

<code>'m4a' | 'aac'</code>


#### PermissionState

<code>'prompt' | 'prompt-with-rationale' | 'granted' | 'denied'</code>


#### RecordingStoppedEvent

Event emitted when a recording completes.

<code><a href="#stoprecordingresult">StopRecordingResult</a></code>


### Enums


#### AudioSessionCategoryOption

| Members                                    | Value                                                     |
| ------------------------------------------ | --------------------------------------------------------- |
| **`AllowAirPlay`**                         | <code>'ALLOW_AIR_PLAY'</code>                             |
| **`AllowBluetooth`**                       | <code>'ALLOW_BLUETOOTH'</code>                            |
| **`AllowBluetoothA2DP`**                   | <code>'ALLOW_BLUETOOTH_A2DP'</code>                       |
| **`DefaultToSpeaker`**                     | <code>'DEFAULT_TO_SPEAKER'</code>                         |
| **`DuckOthers`**                           | <code>'DUCK_OTHERS'</code>                                |
| **`InterruptSpokenAudioAndMixWithOthers`** | <code>'INTERRUPT_SPOKEN_AUDIO_AND_MIX_WITH_OTHERS'</code> |
| **`MixWithOthers`**                        | <code>'MIX_WITH_OTHERS'</code>                            |
| **`OverrideMutedMicrophoneInterruption`**  | <code>'OVERRIDE_MUTED_MICROPHONE_INTERRUPTION'</code>     |


#### AudioSessionMode

| Members              | Value                          |
| -------------------- | ------------------------------ |
| **`Default`**        | <code>'DEFAULT'</code>         |
| **`GameChat`**       | <code>'GAME_CHAT'</code>       |
| **`Measurement`**    | <code>'MEASUREMENT'</code>     |
| **`SpokenAudio`**    | <code>'SPOKEN_AUDIO'</code>    |
| **`VideoChat`**      | <code>'VIDEO_CHAT'</code>      |
| **`VideoRecording`** | <code>'VIDEO_RECORDING'</code> |
| **`VoiceChat`**      | <code>'VOICE_CHAT'</code>      |


#### RecordingStatus

| Members         | Value                    |
| --------------- | ------------------------ |
| **`Inactive`**  | <code>'INACTIVE'</code>  |
| **`Recording`** | <code>'RECORDING'</code> |
| **`Paused`**    | <code>'PAUSED'</code>    |

</docgen-api>

### Credit

This plugin was inspired from: https://github.com/kesha-antonov/react-native-background-downloader
