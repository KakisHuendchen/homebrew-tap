# Disabled draft. Replace URL, hash and version with the accepted public build before enabling.
cask "magi-desktop" do
  version "1.0.0-local-test"
  sha256 "fd52c930c1de40687d07a0fb025369362c995bb7210bd2681c90f0b6118baff0"

  url "https://github.com/shazhudao1412/MAGI-Desktop/releases/download/v1.0.0-local-test/MAGI-Desktop-v1.0.0-arm64-local-test.dmg"
  name "MAGI Desktop"
  desc "Community runtime theme launcher for the official ChatGPT desktop app"
  homepage "https://github.com/shazhudao1412/MAGI-Desktop"

  disable! date: "2026-11-28", because: "has no accepted public release; artwork permissions, CDP hardening and independent Mac validation are pending"

  depends_on arch: :arm64
  depends_on macos: :tahoe
  depends_on maximum_macos: :tahoe

  # Keep this exact-version guard when enabling a future accepted release.
  on_macos do
    if MacOS.full_version.to_s != "26.5"
      disable! date: "2026-11-28", because: "has only been locally tested on macOS 26.5; this OS version is unverified"
    end
  end

  app "MAGI Desktop.app"

  caveats <<~EOS
    This cask is a disabled draft and cannot currently install MAGI Desktop.
    Requires the official ChatGPT desktop app and your own account.
    Recorded local test: macOS 26.5, ARM64, ChatGPT 26.1120.50957 (30866).
    The candidate is ad-hoc signed and not notarized by Apple.
    Do not disable Gatekeeper or remove quarantine globally.
    Public installation remains blocked pending release acceptance.
  EOS
end
