# Bird World 4.0 — Into the Wild

This is an incremental art/performance update to v3, not a photorealistic finished game. All bundled textures and audio remain procedural/synthetic. External downloads were unavailable when preparing the archive. The new feather mesh, closer camera, vegetation and graphics profiles are included and work without network access subject to compilation/testing.

Optional: On a Mac with internet, install Python Pillow and ffmpeg, then run `python3 import_real_assets.py` before building. This replaces selected texture resources with real photographic materials and the call with a recorded eagle. Downloads may fail or the upstream API may change. Check script output. The terrain atlas is still procedural, and ambient sound is still synthetic.

External resources for optional installer:
- Aerial Grass Rock, Poly Haven, CC0: https://polyhaven.com/a/aerial_grass_rock
- Forest Ground 01, Poly Haven, CC0: https://polyhaven.com/a/forrest_ground_01
- Golden eagle.ogg, Bubulcus, CC BY 3.0: https://commons.wikimedia.org/wiki/File:Golden_eagle.ogg ; https://creativecommons.org/licenses/by/3.0/ ; converted to mono WAV if installed.

Graphics menu: Automatic / Legacy / Medium / Ultra. Restart the app after changing. Metal availability is queried at runtime, with GLES2 fallback on unsupported hardware. iOS 9.0, armv7/arm64 retained. Xcode and physical-device testing not performed in this environment.
