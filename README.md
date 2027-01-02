# OpenBot — iOS 15 Port (unofficial)

Unofficial port of the [OpenBot](https://github.com/openbot-hub/openbot) mobile app to **iOS 15**, built with Expo SDK 55. Not affiliated with upstream.

Upstream OpenBot's mobile app requires a newer iOS; this fork backports it so it can run on older devices that are stuck on iOS 15.

## Status

- Branch: `ios15-sdk55`
- Based on upstream OpenBot mobile app, downgraded to Expo SDK 55 for iOS 15 compatibility
- Watch apps, widgets and Live Activities are removed (they need newer iOS APIs)

## Building

An unsigned iOS build workflow is included (`.github/workflows/build-ios-unsigned.yml`). Sideload the resulting IPA with your preferred tool.

## Upstream

For the desktop app, documentation and releases, see the upstream project: https://github.com/openbot-hub/openbot

## License

See [LICENSE](LICENSE). This is an unofficial community port; all credit for OpenBot goes to its upstream authors.
