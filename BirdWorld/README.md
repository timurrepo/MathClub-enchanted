# Bird World 2.0 — Kingdoms of the Sky

Native Objective-C / SceneKit project for Xcode 13.4.1. iOS deployment target 9.0; device architectures armv7 and arm64. Open BirdWorld.xcodeproj, select your signing team, select a physical or generic iOS device and build. Use `lipo -info path/to/BirdWorld.app/BirdWorld` to verify architectures. No compiled IPA is included. macOS/Xcode/device tests were not available.

## Start a life
Create a local profile with a name (3–32 characters) and password (4+ characters). Existing profiles use Sign In; use Pause > Switch profile to change accounts. Local passwords are salted SHA-256 digests, intended for offline game profiles, not a secure online authentication service. Core progress is saved separately per account in NSUserDefaults. No server, email, ads, analytics or purchases.

## Explore and play
Landscape orientation. Drag the left area sideways to turn and vertically to pitch. FLAP adds lift; dive to gain speed, glide to conserve energy, LAND to descend and FORAGE on the ground. A hard landing or collision can hurt you. CALL near a bird opens a text chat. Ask about food, flock, family, flight, trade, quests or night. Some Russian keywords also work. The MAP button opens an atlas with your location, settlement distances, reputation, messages delivered and nights survived.

## The kingdoms
Alderhaven, Frostwatch, River Market and Ember Roost are four settlements with elevated roosts, lanterns, material variations and flying keeper NPCs. Visit each to earn supplies. Ask a keeper about quests to start the migration storyline, then ask all four keepers about quests to deliver the message. Speak to a keeper again after all four replies to become Skywarden. Exchange five seeds for food and healing via `trade`. Night hunters appear after dusk; shelter within 35 units of a settlement center to avoid attacks. Survive until dawn for reputation. One full day/night cycle lasts about four minutes of active gameplay.

## Family and survival
Meet a flock, collect two berry patches, ask about family, and return to your original nest to forage and incubate eggs. Chicks hatch and eventually follow you. Hunger, energy, age and damage affect survival. When a life ends, continue the lineage or begin another life. Saves contain core statistics, position, orientation, family counts, migration progress and discovery history; NPC positions and scenery/food placement are regenerated when the app or profile is reopened.

## Assets and compatibility
2080 x 2080 simulation-unit heightfield, water, rocky uplands, trees and four settlements. Original procedural terrain and eleven material textures, 2048px world map and 1024px materials, 512px variants for 32-bit devices. Five 72-second original synthesized stereo PCM soundscapes selected by location and time of day, plus a bird call. These are synthesized sounds, not wildlife recordings. No filler files, external dependencies or downloaded assets. OpenGL ES 2.0 rendering, reduced population and resolution on 32-bit devices. The game uses simplified aerodynamic forces and manual collision checks, not a validated scientific flight simulator. Chat is deterministic keyword-based dialogue, not generative AI. Interface language: English. This is an expanded playable-design prototype, not a tested commercial release.

## 3.0 — performance and presentation pass
- iOS 9.0 deployment target and armv7/arm64 kept. Metal requested on 64-bit devices; OpenGL ES 2 on armv7. On devices with under 3 GB RAM, 1x rendering, low resolution textures, shorter draw distance and no point lights.
- Static trees grouped into 100-unit chunks, distant chunks and birds hidden, bird wings/body flattened. Lighting updates at 4 Hz and HUD at 5 Hz. Main menu hides the scene and HUD and stops playing the SCNView.
- New terrain texture and elevation profile, more trees near spawn, redesigned menu artwork and compact HUD. Existing profiles, quests, dialogue, family and hazards retained.
- Actual Xcode build and iPhone frame time not measured in this Linux environment. Use Release build and test on real hardware. Art and audio remain procedural.


## 4.1
Settings on login and pause menus: FPS display (actual SceneKit render callback count, sampled once per second), graphics and system/English/Russian language. Language selection applies after fully restarting the app. Profiles and saves use unchanged identifiers. Russian dialogue accepts common Russian keywords. iOS 9.0, armv7/arm64 and renderer selection unchanged. Device build and FPS not tested here.

## 5.0 — Rendering pass
- Metal defaults to a 60 Hz target; OpenGL ES 2.0 retains 30 Hz. Frame rate settings allow a 30 Hz battery mode. Actual FPS depends on hardware and scene.
- Dynamic render scale, measured from rendered frames even when the HUD counter is disabled. Terrain uses independent tiles and shared materials. Added procedural feather, foliage and normal textures, and restricted settlement point lights to Ultra.
- Bundle ID changed to com.timzirob.birdworld; old app data does not migrate automatically.
- iOS 9.0, armv7/arm64 and Xcode 13.4.1 build settings retained. No device or macOS compilation test available. New textures are procedural, not photographs; optional real-asset importer retained.

## 5.1 — High refresh rate
Automatic target follows screen capability (up to 120 FPS). Optional 30/60/120 caps; 120 option only on compatible displays. iOS 15 frame-rate range, iOS 10 preferred FPS and iOS 9 frameInterval fallback. Info.plist opts into high refresh rates. Actual throughput is hardware-dependent; no device test. Settings apply after restart.

## 5.2 — Camera and compact assets
Left half: steer/pitch. Right half: drag to orbit 360 degrees without changing flight direction. CAMERA cycles follow/front/side/wide/free; after a drag, tap to return behind the bird. Terrain-aware camera smoothing. Regional audio converted to AAC-LC stereo 160 kb/s, preserving all five recordings and original sample rate; call.wav and all textures retained. Autosave uses elapsed-time scheduling. iOS 9.0+, armv7/arm64, Xcode 13.4.1, com.timzirob.birdworld unchanged.
