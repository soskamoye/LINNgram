# LinnGram IPA build

The `Build LinnGram IPA` GitHub Actions workflow compiles the full Telegram-iOS target and uploads an unsigned IPA as the `LINNgram-unsigned-IPA` workflow artifact. It does not publish a GitHub release automatically.

The build uses `TELEGRAM_API_ID` and `TELEGRAM_API_HASH` from repository Actions secrets and targets iOS 15 or later. The workflow runs on macOS with Xcode and Bazel.

Open the successful workflow run, then download the artifact from its **Artifacts** section. Install and test it with your TrollStore setup.
