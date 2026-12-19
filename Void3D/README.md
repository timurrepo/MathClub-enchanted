# VOID / LAST SIGNAL — BLACKSITE 2.0
Native first-person 3D survival horror prototype. Objective-C, SceneKit, OpenGL ES 2.0, UIKit, AVFoundation. No dependencies or network.

## Build
Open Void.xcodeproj using Xcode 13.4.1 (iOS 15.5 SDK). Select Void scheme and a signing team or build unsigned for testing. Device architecture settings: armv7 + arm64, deployment iOS 9.0, bitcode disabled. On macOS verify with `xcodebuild -project Void.xcodeproj -scheme Void -configuration Release -sdk iphoneos CODE_SIGNING_ALLOWED=NO build`, then `lipo -info` on the resulting Void.app/Void executable. A signed build is required for physical devices. Modern App Store submission requirements are separate from legacy sideloading.

## Play
Landscape. Left half drag to walk; right half drag to aim. Hold FIRE to shoot; LOAD reloads; LIGHT toggles torch. Find the yellow core and red exit in each of three sectors. Blue supplies replenish ammunition and battery; green kits restore health. Monsters follow corridors using breadth-first search and attack nearby players. Continue restores the start of the last sector, not exact mid-sector state. Graphics toggle applies when building the next sector; 32-bit builds default to low resolution and fewer decorative meshes.

## Validation and limitations
All 3 maps checked for reachability from spawn to each item and exit. Sources and resource references inspected; no macOS/Xcode environment was available, so compilation, binary slices, actual device compatibility and FPS are unverified. Original procedural low-poly geometry and synthesized audio; no external assets. This is a playable-design prototype, not a finished commercial game.
