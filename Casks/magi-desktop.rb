# Experimental pre-release; not a production or independently validated build.
cask "magi-desktop" do
  version "1.0.0-local-test"
  sha256 "fd52c930c1de40687d07a0fb025369362c995bb7210bd2681c90f0b6118baff0"

  url "https://github.com/shazhudao1412/MAGI-Desktop/releases/download/v1.0.0-local-test/MAGI-Desktop-v1.0.0-arm64-local-test.dmg"
  name "MAGI Desktop"
  desc "Experimental runtime theme launcher for the ChatGPT desktop app"
  homepage "https://github.com/shazhudao1412/MAGI-Desktop"

  on_macos do
    unless ["26.5", "26.5.0", "26.6.2"].include?(MacOS.full_version.to_s)
      disable! date: "2026-11-28", because: "is restricted to macOS 26.5 and 26.6.2 for experimental testing"
    end
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe
  depends_on maximum_macos: :tahoe

  app "MAGI Desktop.app"

  caveats <<~EOS
    Experimental pre-release: independent installation and security testing are pending.
    Requires the official ChatGPT desktop app and your own account.
    Recorded local test: macOS 26.5, ARM64, ChatGPT 26.1120.50957 (30866).
    macOS 26.6.2 is allowed for experimental testing only; runtime compatibility is unverified.
    Save your work, quit ChatGPT completely, then open MAGI Desktop from Applications.
    The build is ad-hoc signed and not notarized by Apple.
    Do not disable Gatekeeper or remove quarantine globally.
    The launcher enables local CDP; other local processes may access the renderer.
    Quit ChatGPT when not in use. Do not expose the debugging port to other devices.
    Artwork redistribution permissions, source licensing and CDP hardening remain unresolved.
    See https://github.com/shazhudao1412/MAGI-Desktop for details.
  EOS
end
