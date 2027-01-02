# Hansavest iOS build

The `ios-ipa` branch contains a native iOS wrapper around the existing Hansavest HTML application.

## Build

1. Open the repository's **Actions** tab.
2. Select **Build Hansavest iOS IPA**.
3. Choose **Run workflow** on branch `ios-ipa`.
4. When the run succeeds, download the `Hansavest-unsigned-IPA` artifact.

The workflow builds on a GitHub-hosted macOS runner and packages an **unsigned** IPA. It does not use or upload an Apple ID, certificate, or provisioning profile. Sign the IPA on your Mac with Sideloadly before installing it on the iPhone.

## App data

The wrapper uses the persistent default WKWebView data store. The existing HTML application continues to use its IndexedDB and localStorage logic. This initial wrapper does not yet implement a separate iCloud Drive backup bridge.

## Current limitations

The HTML still references Tailwind's CDN script, the SheetJS CDN bundle, and Google Fonts. Those resources may require an internet connection. A later offline-hardening pass should vendor the required assets and verify all import/export and photo flows on a physical iPhone.
