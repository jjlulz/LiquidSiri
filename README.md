# LiquidSiri — iOS 12 compatibility port

This branch targets iOS 12.0 on arm64 devices (including iPod touch 6th generation). It intentionally removes the SwiftUI/Swift 6 build path and the original high-frequency Metal glass renderer, replacing those visuals with a lightweight UIKit blur/gradient implementation and a small Core Animation Siri wave.

## Build

Requires Theos and an iOS 12 SDK/toolchain. From this directory run:

```sh
make clean
make package FINALPACKAGE=1
```

The package is rootful (iOS 12 jailbreaks). `ARCHS=arm64` is intentional for the iPod touch 6th generation.

## Compatibility and safety notes

- Deployment target: iOS 12.0.
- SwiftUI is not used (it requires iOS 13+).
- Metal rendering is not used in this compatibility build; the UIKit fallback is deliberately less expensive on the A8.
- This is a source-level compatibility port, not a guarantee of crash-free operation on every iOS 12 Siri build. Apple changed private Siri classes between iOS releases. Test with a jailbreak-safe recovery method and remove the tweak if SpringBoard enters a respring loop.
- The existing preferences UI is retained, but the old rootless paths are not needed on typical iOS 12 rootful jailbreaks.

Original project: LiquidSiri by Thijs Mussig.
