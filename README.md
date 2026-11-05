# Jarvis launcher for Meta glasses

Say **"Hey Meta, open the Grok Bot app"** on your Meta glasses, and Jarvis starts a
Grok Bot voice chat with your Bot named Jarvis. You talk through the glasses.

```
"Hey Meta, open the Grok Bot app"
        │
   Meta glasses ──► Meta AI app ──► Jarvis (this app)
                                       │  runs the "Call Jarvis" shortcut
                                       ▼
                         Grok Bot › Start Voice Chat › Jarvis
```

This app is built with Meta's Wearables Device Access Toolkit 1.0.1. Its voice-launch
code follows Meta's own BirdSpotter sample.

## What you need

- An iPhone with the Meta AI app, the Grok Bot app, and supported glasses (Ray-Ban Meta
  Gen 1 or Gen 2, Ray-Ban Display, Oakley Meta HSTN or Oakley Meta Vanguard)
- Developer Mode on in Meta AI (Settings → App Info → tap the version 5 times)
- A free GitHub account and a free Apple ID
- AltStore Classic on your iPhone (installed once from a Windows PC or Mac)

## 1. Make the Grok shortcut

In the Shortcuts app, create a shortcut named exactly **Call Jarvis** with one action:
**Grok Bot → Start Voice Chat**, with the Bot set to **Jarvis**. Run it once by hand to
check that Jarvis answers.

## 2. Build the app on GitHub

1. Create a new **public** repository on GitHub. Public repos get free macOS build time.
2. Upload everything in this folder, including the hidden `.github` folder.
3. Open the **Actions** tab. The "Build Jarvis" run starts by itself (or press
   **Run workflow**). It takes a few minutes.
4. When it's green, open the repo's **Releases** page on your iPhone and download
   **Jarvis.ipa**.

## 3. Install with AltStore

1. Install AltStore Classic on your iPhone using AltServer on your PC (one time).
2. On the iPhone, turn on Developer Mode (Settings → Privacy & Security), install
   LocalDevVPN from the App Store, and tap **Set up Remote AltServer** in AltStore's settings.
3. In AltStore, go to **My Apps**, tap **+**, and choose **Jarvis.ipa**.

AltStore refreshes the app in the background every week. The PC can stay off.

## 4. Connect Jarvis to Meta AI

1. Open Jarvis and tap **Connect to Meta AI**.
2. Approve it in the Meta AI app. You'll come back to Jarvis.
3. Status should show **Meta AI: Connected** and **Hey Meta: Listening**.

## 5. Use it

Put on your glasses and say **"Hey Meta, open the Grok Bot app."** Include "the", and say
"open" rather than "start".

## If something doesn't work

- **The test button doesn't call Jarvis:** the shortcut name in Jarvis must match the
  Shortcuts app exactly.
- **Meta AI says it can't open the app:** wait up to an hour after connecting, restart
  the glasses, and try again. Voice launch in Developer Mode isn't officially supported
  by Meta, though it has worked for other developers.
- **Nothing happens with the phone locked:** iOS may need you to unlock before Jarvis
  can switch to Shortcuts. Try with the phone unlocked first.
- **Backup:** set your iPhone's Action Button to the "Call Jarvis" shortcut.

The **Recent activity** list in the app shows each step, which helps pinpoint where it stops.
