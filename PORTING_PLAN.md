# iOS Porting Plan

This document tracks the work required for a genuine iOS port. A feature is not considered complete because a button or screen exists; it must be connected to a supported service and tested.

## Platform boundary

The original Spotifast is a desktop application. Its egui/eframe UI, desktop window management, tray integration, OS media controls, filesystem integrations, local audio device pipeline, and desktop-specific rendering cannot be copied directly into a SwiftUI iOS app.

Some features depend on Spotify interfaces that are private, undocumented, restricted, or unavailable to new Spotify developer applications. They must not be treated as guaranteed iOS capabilities. The port will use documented Spotify APIs and supported iOS playback integrations. It will not extract protected audio, impersonate Spotify's official clients, or bypass playback restrictions.

## Feature groups to assess

| Feature group | iOS direction | Status |
|---|---|---|
| Account sign-in | OAuth Authorization Code with PKCE; Keychain token storage | Not implemented |
| Home and personalized shelves | Use documented endpoints where the account/app is eligible | Not implemented |
| Search | Tracks, artists, albums and other supported catalogue entities | Not implemented |
| Library | Saved tracks, albums, artists, playlists and supported shows/episodes | Not implemented |
| Playlist management | Create/edit/follow and track ordering where API permissions allow | Not implemented |
| Playback controls | Use supported Spotify playback APIs / SDK and account eligibility | Not implemented |
| Queue and device selection | Only controls exposed by supported playback integration | Not implemented |
| Lyrics | Only licensed/authorized sources; availability varies | Not implemented |
| Listening history and statistics | Documented user data only; respect scopes and API limits | Not implemented |
| Equalizer/audio effects | Only if the iOS audio path legally and technically permits it | Not implemented |
| Winamp/WMP skins and MilkDrop | Desktop-specific; not a direct iOS port | Not implemented |
| Local music files | Separate iOS local-file feature, if added | Not implemented |
| Desktop integrations (tray, hotkeys, autostart, filesystem) | Not applicable or replaced by iOS-native equivalents | Not applicable |

## Milestones

1. **Build baseline:** generate the Xcode project, compile on a macOS runner, and preserve build logs.
2. **Authentication:** implement PKCE, redirect handling, token refresh, Keychain storage, cancellation, and sign-out tests.
3. **API foundation:** typed models, authenticated HTTP client, pagination, retry/backoff for rate limits, and unit tests.
4. **Core app:** Home, Search, Library, artist, album, track, and playlist screens with loading/error/empty states.
5. **Mutations:** playlist and library actions with confirmation and error recovery.
6. **Playback:** integrate only a currently supported playback path; verify account eligibility and all controls on a physical device.
7. **Parity review:** compare each original feature against the platform boundary above and document omissions.
8. **Release validation:** test on supported iOS versions and devices; produce a signed IPA only after signing is configured.

## Acceptance criteria

- A clean GitHub Actions build succeeds from a fresh checkout.
- Authentication and API unit tests pass.
- No credentials or tokens are committed to the repository or written to logs.
- API errors, rate limits, expired sessions, offline state, and missing permissions have usable UI.
- Playback is verified on a physical iPhone with an eligible Spotify account.
- Each feature is marked complete only after implementation and its relevant test evidence are recorded.
- Signed IPA installation is tested separately from unsigned CI packaging.

## Signing

The current workflow can create an unsigned build artifact. A physical iPhone requires a valid Apple signing identity and provisioning profile. Signing material must be stored only as protected GitHub Actions secrets and must never be pasted into issues or chat.
