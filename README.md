# Spotifast iOS Port

A native SwiftUI iOS implementation inspired by [crmne/spotifast](https://github.com/crmne/spotifast).

## Current status

This is an initial iOS project scaffold, not a completed port. It contains a SwiftUI shell with Home, Search, and Library tabs.

The original Spotifast application is a desktop client with platform-specific playback and integration components. Those components cannot be carried over unchanged to iOS. The iOS implementation must use supported Spotify authentication and APIs and respect Spotify's current platform and playback requirements.

## Build with GitHub Actions

The workflow at `.github/workflows/ios-build.yml` runs on GitHub's macOS runner:

1. Installs XcodeGen.
2. Generates the Xcode project from `project.yml`.
3. Builds for a generic iOS device without signing.
4. Packages the app as an unsigned IPA artifact.

The workflow runs on pushes and pull requests to `main`, or manually from **Actions → iOS build → Run workflow**.

The resulting artifact is named `Spotifast-unsigned-ipa`.

**Important:** an unsigned IPA is a build artifact, not an installable iPhone app. Installing on a physical iPhone requires signing with a valid Apple development/distribution certificate and provisioning profile. Do not commit signing certificates, private keys, or provisioning profiles to this repository.

## Development

Requirements: Xcode 16 or later, XcodeGen, and iOS 17 SDK.

```sh
brew install xcodegen
xcodegen generate
open Spotifast.xcodeproj
```

## Planned implementation

- Spotify Authorization Code with PKCE.
- Secure token storage in Keychain.
- Supported Spotify Web API features (search, library, playlists, metadata).
- Native iOS playback integration only where permitted by Spotify's current platform requirements.
- Unit tests for authentication, API clients, and state handling.

## License and attribution

The original Spotifast project is licensed under MIT. This repository is a separate iOS implementation scaffold; retain required notices when reusing original code. Spotify is a trademark of Spotify AB. This project is not affiliated with or endorsed by Spotify.
