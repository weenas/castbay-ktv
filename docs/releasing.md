# Android release process

The release workflow builds a signed Android APK and publishes it with a SHA-256 checksum when a `v*` tag is pushed.

## GitHub Actions secrets

Configure these repository Actions secrets before the first release:

| Secret | Value |
| --- | --- |
| `ANDROID_KEYSTORE_BASE64` | Base64-encoded release keystore |
| `ANDROID_KEYSTORE_PASSWORD` | Keystore password |
| `ANDROID_KEY_ALIAS` | Signing key alias |
| `ANDROID_KEY_PASSWORD` | Signing key password |

Keep the release keystore backed up privately. Android accepts updates only when they are signed with the same key. Do not commit the keystore, passwords, or signing properties.

## Publish

1. Merge the release changes into `main` and confirm the GitHub Actions secrets are present.
2. Confirm `versionName` and `versionCode` in `app/build.gradle` are incremented.
3. Create and push a tag matching the app version, for example `v1.0.0`. The workflow rejects a tag that does not match `versionName`.
4. The `Build and publish Android release` workflow builds `:app:assembleRelease`, verifies the APK signature and package ID, then publishes the APK and `.sha256` file as a GitHub Release.
5. Verify the release asset and checksum. The in-app updater reads the latest release from this repository.

To retry a failed publish without deleting or recreating its tag, run the workflow manually from the Actions tab and provide the existing tag as input.

## Package name change

The application ID is `com.weenas.ktv`. Android treats this as a different app from the upstream package, so the first install does not inherit the old app's private settings or database. Existing songs in the shared external `MaidongKTV` directory remain available to the new app. The branded app starts at version `1.0.0` with version code `1`.

## License and distribution

This repository retains the upstream license. Review its non-commercial restriction before distributing builds or using the app in a commercial setting.
