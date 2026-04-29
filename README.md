
# Freelance Time Tracker

![Dev Build & Validate](https://github.com/schoedel-learn/freelance-time-tracker/actions/workflows/dev-build.yml/badge.svg)

A comprehensive time tracking and project management application for freelancers. This app is designed to manage projects, time logs, invoices, goals, and timelines efficiently.

Developed by **CodēCodes**  
Portfolio: [CodēCodes Portfolio](https://www.cod-e-codes.com/)  
GitHub: [CodēCodes GitHub](https://github.com/Cod-e-Codes)

## Features
- **Project Management**: Add, edit, and delete projects with details like deadlines, hourly rates, and client information.
- **Time Tracking**: Log work sessions with start and end times, calculate durations, and track total logged hours per project.
- **Invoices**: Generate professional invoices with task details, calculate taxes, and save or share as PDFs.
- **Goals**: Set and track project-specific goals, measure progress, and visualize completion rates.
- **Timelines**: Manage project timelines with events and milestones.
- **Documents**: Upload, view, and manage project-related documents.
- **Tabs for Details**: Navigate between project tabs like details, goals, documents, timelines, and timesheets.

## Development Setup

### Prerequisites

| Tool | Minimum version | Install guide |
|------|-----------------|---------------|
| Flutter SDK | 3.24.x (Dart ≥ 3.5.1) | [flutter.dev/get-started](https://docs.flutter.dev/get-started/install) |
| Dart SDK | ships with Flutter | — |
| Git | any recent | [git-scm.com](https://git-scm.com/) |

> **Platform note:** The `android/`, `ios/`, `linux/`, `macos/`, `web/`, and `windows/` platform
> folders are excluded from version control (`.gitignore`). Flutter regenerates them automatically
> when you add a target platform.

### Quick start

```bash
# 1. Clone the repository
git clone https://github.com/schoedel-learn/freelance-time-tracker.git
cd freelance-time-tracker

# 2. Install dependencies
flutter pub get

# 3. Run the app on a connected device / emulator
flutter run

# To target a specific platform (example: web)
flutter create --platforms=web .   # generates the web/ folder once
flutter run -d chrome
```

### Run the static analyser

```bash
flutter analyze
```

### Run the unit tests

```bash
flutter test --reporter=compact
```

Tests live in `test/model_test.dart` and cover the pure-Dart business logic of the
`Project` and `TimeLog` models (no device or Hive initialisation required).

### Build a release artefact (web example)

```bash
flutter create --platforms=web .   # only needed once
flutter build web --release        # output → build/web/
```

### CI / GitHub Actions

The repository ships with a workflow at `.github/workflows/dev-build.yml` that
runs automatically on every push and pull-request to `main`. It performs the
following checks on `ubuntu-latest` with the latest stable Flutter:

1. `flutter pub get` — resolve dependencies
2. `flutter analyze` — static analysis
3. `flutter test` — unit tests
4. `flutter build web --release` — full web build smoke-check

## Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/schoedel-learn/freelance-time-tracker.git
   ```
2. Navigate to the project directory:
   ```bash
   cd freelance-time-tracker
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## How to Use
1. **Add Projects**: Use the "Add Project" button to create a new project. Provide details such as project name, hourly rate, deadline, and client email.
2. **Track Time**: Log your work sessions and view total time logged for each project in the Timesheet tab.
3. **Generate Invoices**: Add tasks, calculate totals, and generate professional invoices as PDFs in the Invoice tab.
4. **Set Goals**: Define and track project-specific goals in the Goals tab.
5. **Manage Timelines**: Add events to the project timeline and view them in the Timeline tab.
6. **Upload Documents**: Manage project documents in the Documents tab.

## Dependencies
This app uses the following packages:
- **Hive**: Local database for storing project and time log data.
- **Provider**: State management for projects and app settings.
- **Flutter Backdrop**: A modern backdrop navigation component for easy tab navigation.
- **PDF Widgets**: Generate professional invoices as PDFs.
- **Path Provider**: Access application directories for file storage.
- **File Picker**: Upload documents and manage files.

## Screenshots

Below are some screenshots showcasing the app's features:

### Home Screen
<img src="./homescreen.png" alt="Home Screen" width="400" />  

### Project Details
<img src="./details.png" alt="Project Details" width="400" />  

### Documents Tab
<img src="./documents.png" alt="Documents Tab" width="400" />  

### Goals Tab
<img src="./goals1.png" alt="Goals Tab - View 1" width="400" />  
<img src="./goals2.png" alt="Goals Tab - View 2" width="400" />  

### Invoice Generation
<img src="./invoice1.png" alt="Invoice Generation - View 1" width="400" />  
<img src="./invoice2.png" alt="Invoice Generation - View 2" width="400" />  
<img src="./invoice3.png" alt="Invoice Generation - View 3" width="400" />  

### Timeline
<img src="./timeline1.png" alt="Timeline - View 1" width="400" />  
<img src="timeline2.png" alt="Timeline - View 2" width="400" />  

## License
This project is licensed under the MIT License. See the LICENSE file for more details.

---

Developed with ❤️ by CodēCodes
