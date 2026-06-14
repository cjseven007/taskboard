# Taskboard

Follow these steps to clone, configure, and launch the application locally.

### Step 1: Clone the Repository

```bash
git clone https://github.com/cjseven007/taskboard.git
cd taskboard
```

### Step 2: Fetch Project Dependencies

Download all required packages defined in the `pubspec.yaml` manifest file:

```bash
flutter pub get
```

### Step 3: Launch a Development Device

Ensure you have a target device active. You can view available devices using:

```bash
flutter devices
```

- **Android**: Launch an Android Virtual Device (AVD) from Android Studio or connect a physical device with USB debugging enabled.
- **iOS**: Open the iOS Simulator via Xcode (`open -a Simulator`).
- **Web**: Ensure Google Chrome or Microsoft Edge is installed.

### Step 4: Run the Application

Execute the run command to compile the application and activate Stateful Hot Reload:

```bash
flutter run
```

---
