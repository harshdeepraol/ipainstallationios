# Welcome Sir — iOS app

A minimal SwiftUI iPhone app. Tap **Submit** and it displays **Welcome Sir!**

## Requirements
- A Mac with Xcode 15 or later (Xcode 16 or later recommended).
- An Apple Account. A paid Apple Developer Program membership is not required to run it on your own iPhone directly from Xcode.

## Open and run
1. Unzip this project on a Mac.
2. Open `WelcomeSir.xcodeproj` in Xcode.
3. Select the `WelcomeSir` project, then the `WelcomeSir` target.
4. Under **Signing & Capabilities**, enable **Automatically manage signing**.
5. Select your own **Personal Team**. If prompted, sign in with your Apple Account in Xcode Settings → Accounts.
6. Connect your iPhone by USB, unlock it, and trust the Mac if prompted. You can also use wireless debugging after pairing.
7. Select your iPhone as the run destination and press **Run** (▶).
8. If iOS asks you to enable Developer Mode, follow Settings → Privacy & Security → Developer Mode, restart, and confirm.

This installs the app directly on your personal iPhone. With a free Apple Account, the development provisioning typically needs refreshing after 7 days; reconnect to Xcode and run it again.

## Export an IPA
For a normally distributable, signed IPA:
1. Enroll in the Apple Developer Program (typically US$99/year; price and eligibility can vary).
2. In Xcode, choose **Any iOS Device (arm64)** as the destination.
3. Select Product → Archive.
4. In Organizer, choose the archive → Distribute App.
5. Choose the distribution method appropriate to your use (for a personal device, Ad Hoc requires the device to be registered; TestFlight is another option).
6. Follow Xcode's signing/export steps to create the IPA.

An IPA must be signed with a valid provisioning profile. The project source alone cannot create a usable signed IPA.

## Windows note
This is a native iOS SwiftUI project, so it must be built and signed with Xcode on macOS. Windows alone cannot compile or sign an iOS IPA. You can use a Mac you own, a trusted cloud Mac service, or ask someone with a Mac to build it. Do not share your Apple Account password with a build provider.

## App details
- App name: Welcome Sir
- Bundle identifier: `com.example.WelcomeSir` (change this to a unique identifier before signing)
- Minimum deployment target: iOS 16.0
- No network access, analytics, accounts, or data collection.


## Build the IPA using Windows + GitHub Actions (no Mac required locally)

This project includes `.github/workflows/build-ipa.yml`. GitHub runs the build on a hosted macOS runner:
1. Create a GitHub account and a **new repository**. A private repository is fine.
2. Extract this ZIP, then upload all project files (including the hidden `.github` folder) to the repository. Alternatively, use GitHub Desktop to commit and push the extracted folder.
3. On GitHub, open the repository → **Actions** → **Build Welcome Sir IPA** → **Run workflow**.
4. Wait for the workflow to finish. Open the completed run and download the `WelcomeSir-unsigned-IPA` artifact. Extract it to obtain `WelcomeSir-unsigned.ipa`.

The workflow creates an **unsigned IPA** on GitHub's macOS runner. It is not directly installable yet; use a Windows sideloading tool such as Sideloadly to sign it with your Apple Account and install it:
- Download Sideloadly only from https://sideloadly.io/.
- Follow its current Windows setup instructions, connect the iPhone by USB, and load the IPA.
- A free Apple Account can be used, but Apple's free provisioning limits sideloaded apps to 7 days and up to 3 active sideloaded apps. Re-sign/reinstall before expiry. Sideloadly's auto-refresh may help when the PC can see the phone over USB or configured Wi-Fi.
- On iOS 16 or later, enable Developer Mode if prompted: Settings → Privacy & Security → Developer Mode.

Security: the GitHub workflow does not need your Apple Account password or signing credentials. Do not put Apple passwords, certificates, or private keys in the repository. The source code is public to anyone if you choose a public GitHub repository; choose private if you want to keep it private. GitHub-hosted macOS runner usage is subject to your account's current Actions limits and billing rules.
