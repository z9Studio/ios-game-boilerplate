# iOS Game Boilerplate

Native iOS game template for z9Studio: **Swift 6 + SwiftUI + SpriteKit**, iOS 17+, built with Xcode 26.
No engine, no third-party runtime dependencies. Lean on purpose: smooth-frame defaults, store-ready
settings and CI to TestFlight, and no game code.

## What's inside

| Area | Choice | Why |
|---|---|---|
| Rendering | SpriteKit in a SwiftUI `SpriteView`, 120 fps on ProMotion | Apple's Metal-backed 2D engine; `CADisableMinimumFrameDurationOnPhone` unlocks >60 Hz on iPhone |
| Game loop | `FixedStep` (60 Hz simulation) + interpolated rendering | Deterministic gameplay, smooth at any refresh rate, no catch-up burst after a hitch |
| Architecture | Logic in the `GameCore` Swift package, thin app target | Same split as [isowords](https://github.com/pointfreeco/isowords): logic builds and tests with `swift test` |
| Project | [XcodeGen](https://github.com/yonaskolb/XcodeGen) `App/project.yml` | No `.xcodeproj` in git, no pbxproj merge conflicts |
| Concurrency | Swift 6 language mode (strict concurrency) | Data races are compile errors |
| Platform | Game Center sign-in, full screen, hidden status bar and home indicator | Standard iOS game shell |
| Store | Privacy manifest, `ITSAppUsesNonExemptEncryption = false`, opaque placeholder icon | Passes App Store Connect checks; no export-compliance prompt |
| Quality | `swift format` (ships with Xcode), Swift Testing | No extra tools to install |
| CI | GitHub Actions on `macos-26`: lint, test, build; tag `v*` uploads to TestFlight | `xcodebuild` + App Store Connect API key, no fastlane/Ruby |

```
Package.swift            # GameCore package
Sources/GameCore/        # pure game logic (no UIKit/SpriteKit)
Tests/GameCoreTests/
App/project.yml          # XcodeGen spec for the iOS app
App/Sources/             # GameApp (SwiftUI), GameScene (SpriteKit), GameCenter
App/Resources/           # Assets.xcassets, PrivacyInfo.xcprivacy
App/ExportOptions.plist  # TestFlight upload settings
```

## First use

1. **Use this template** on GitHub and clone.
2. `brew install xcodegen`
3. `APPLE_TEAM_ID=XXXXXXXXXX xcodegen generate --spec App/project.yml && open App/Game.xcodeproj`
4. Rename: `PRODUCT_BUNDLE_IDENTIFIER` (`com.z9studio.game`) and `CFBundleDisplayName` in `App/project.yml`.
   Replace `AppIcon.png` (1024x1024, no transparency).
5. Put game rules in `Sources/GameCore` with tests; keep `App/` for rendering, input and Apple frameworks.

Re-run `xcodegen generate` after adding files or changing `project.yml`.

## How a frame works

`GameScene.update` feeds elapsed time to `FixedStep`, runs the simulation in fixed 1/60 s steps, then draws
the blend of the last two states using `clock.alpha`. A 120 Hz display gets new positions every frame even though
gameplay runs at 60 Hz. For a faster-paced game, raise `FixedStep(hz:)`.

## Release

Add repository secrets, then push a tag `v1.2.3`: CI archives, signs (automatic, cloud-managed certificates)
and uploads to TestFlight with version 1.2.3 and build number = workflow run number.

| Secret | Value |
|---|---|
| `APPLE_TEAM_ID` | 10-character team ID |
| `ASC_KEY_ID`, `ASC_ISSUER_ID` | App Store Connect API key (Users and Access > Integrations), role Admin |
| `ASC_KEY_P8_BASE64` | `base64 -i AuthKey_XXXX.p8` |

Create the app record in App Store Connect once before the first upload.

## Add when your game needs it

Not included so the template stays small: Core Haptics, audio engine, IAP (StoreKit 2), leaderboards/achievements UI,
save games (iCloud), analytics and crash reporting, localization, fastlane/match for manual signing.

## References

[pointfreeco/isowords](https://github.com/pointfreeco/isowords) (native iOS game, package-first layout),
[XcodeGen](https://github.com/yonaskolb/XcodeGen),
[InvadingOctopus/octopuskit](https://github.com/InvadingOctopus/octopuskit) and
[cocoatoucher/Glide](https://github.com/cocoatoucher/Glide) (SpriteKit/GameplayKit engines),
[danqing/2048](https://github.com/danqing/2048) and [eleev/flappy-fly-bird](https://github.com/eleev/flappy-fly-bird) (SpriteKit games),
[Fix Your Timestep](https://gafferongames.com/post/fix_your_timestep/) (game loop).
