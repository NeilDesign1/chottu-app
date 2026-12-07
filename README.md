# Chottu

Native iOS SwiftUI app for Chottu — a group-chat AI assistant — built from the
Figma design file, targeting iOS 26+.

## Setup

This project uses [XcodeGen](https://github.com/yonaskolb/XcodeGen) to generate
the Xcode project from `project.yml`, so the `.xcodeproj` itself isn't checked
into the repo.

```sh
brew install xcodegen   # if you don't have it
xcodegen generate
open Chottu.xcodeproj
```

## Structure

- `Chottu/App` — app entry point, root view
- `Chottu/DesignSystem` — shared colors, metrics, and components (segmented
  control, glass buttons, etc.)
- `Chottu/Features` — one folder per feature area (Onboarding, Home, Chat,
  GroupChat, Activity, Apps, Rewards, Profile, NewChat, JoinGroup, Schedules,
  Notifications, Suggestions)
- `Chottu/Resources/Assets.xcassets` — app icon, images, and colors
