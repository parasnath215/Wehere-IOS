# WeHere - iOS Frontend

Welcome to the **WeHere** frontend source code. This project is built using native **SwiftUI** to create a calming, warm, and safe mental health support network.

## Prerequisites
- A Mac running macOS 13.0 or later
- **Xcode 14** or later (available on the Mac App Store)
- Target: iOS 16.0+

## Local Run Instructions

Since this repository currently contains the raw, modular SwiftUI views and themes, here is how you can quickly preview and run the app locally:

### 1. Create a New Xcode Project
1. Open Xcode and select **Create a new Xcode project**.
2. Select **iOS** > **App** and click **Next**.
3. Name your product `WeHere`.
4. Ensure **Interface** is set to **SwiftUI** and **Language** is **Swift**.
5. Click **Next** and save the project on your machine.

### 2. Import the Code
1. In Xcode's Project Navigator (left sidebar), locate the default `ContentView.swift` and **delete** it (Move to Trash).
2. Drag and drop the entire `WeHere` folder from this directory (which contains the `Theme/` and `Views/` folders) directly into your Xcode Project Navigator.
3. Make sure **"Copy items if needed"** is checked when prompted.

### 3. Build & Run
1. Select your preferred iOS Simulator (e.g., iPhone 15 Pro) from the top bar in Xcode.
2. Hit the **Play** button or press `Cmd + R` on your keyboard.
3. The app will compile and launch the beautifully animated Onboarding view in the simulator!

> **Tip:** You can also view live previews directly in Xcode without running the simulator. Just open `ContentView.swift` or `OnboardingView.swift` and click the **Canvas preview** button on the right side of the screen.

---

## What's Included?
- **ColorExtension.swift**: The central design system containing the programmatic colors (Soft Sky Blue, Sage Green, and Deep Navy). Automatically handles dynamic light/dark modes.
- **ContentView.swift**: The main navigation tab bar featuring custom rounded geometries and haptic feedback.
- **OnboardingView.swift**: The step-by-step safe entry view for new users, including intention selection, smooth state transitions, and breathing animations.

---

## Testing & Previewing on Windows

Since SwiftUI is an Apple-proprietary framework, native compiling and simulators are restricted to macOS. However, if you are developing on a Windows machine, here are the best ways to preview, edit, and test your code:

### 1. Cloud macOS Environments
To run Xcode and the official iOS Simulator directly from Windows, you can rent a cloud-based macOS desktop:
* **MacinCloud** (https://www.macincloud.com): Provides remote access to a Mac desktop via Remote Desktop (RDP) or web browser. You can copy this project onto the cloud Mac, open Xcode, and run the simulator.
* **Xcode Cloud / Codemagic**: If you connect this repository to a remote build tool, you can build and distribute test versions to your physical iOS device via TestFlight.

### 2. Interactive Simulation for Free (GitHub Actions + Appetize.io)
You can set up a completely free, automated pipeline to test your SwiftUI app in your Windows browser:
1. **Host on GitHub:** Upload your SwiftUI project to a public GitHub repository.
2. **GitHub Actions (Free Build):** Create a GitHub Action using a `macos-latest` runner (free for public repos). Configure it to compile a Simulator build of your app (generating a `.app` package) and zip it.
3. **Appetize.io (Free Simulator streaming):** Create a free account on **Appetize.io** (100 free streaming minutes per month). You can upload the zipped `.app` file built by GitHub Actions to Appetize, and it will run the app in an interactive iOS simulator directly inside your Windows web browser!

### 3. Web-Based Compilers & Sandboxes
* **SwiftFiddle** (https://swiftfiddle.com): Great for testing Swift-only logic, models, helper functions, and code segments. (Note: It does not render interactive iOS SwiftUI canvases).
* **Tokamak** (https://tokamak.design): A SwiftUI-compatible framework that compiles Swift into WebAssembly to run SwiftUI-like code in a browser.

### 4. macOS Virtualization (Local)
* **Virtual Machine**: You can set up a macOS virtual machine on Windows using **VirtualBox** or **VMware Workstation Pro**. Once macOS is running inside the VM, you can install Xcode and preview your work locally on Windows. *Requires a powerful host PC (minimum 16GB RAM and a multi-core processor).*
