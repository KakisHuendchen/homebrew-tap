cask "to-kaki" do
  version "0.5.4"
  sha256 "495ee7c83225681fc0e51011e9fa59fe79198f8d358b60646fac0b847676d688"

  url "https://github.com/shazhudao1412/MAGI-Desktop/releases/download/to-kaki-v0.5.4/to-kaki.dmg"
  name "to kaki"
  desc "to kaki"
  homepage "https://github.com/shazhudao1412/MAGI-Desktop/tree/to-kaki"

  depends_on arch: :arm64
  depends_on macos: :tahoe
  depends_on maximum_macos: :tahoe

  app "to kaki.app"

  caveats <<~EOS
    Experimental pre-release; independent installation and security testing are pending.
    Requires the official ChatGPT desktop app and your own account.
    Save your work and quit ChatGPT completely before opening to kaki.
    The build is ad-hoc signed and not notarized by Apple.
    Do not disable Gatekeeper globally.
    The launcher enables local CDP; other local processes may access the renderer.
    Quit ChatGPT when not in use. Do not expose the debugging port to other devices.
    Artwork redistribution permissions, source licensing and runtime compatibility remain unverified.
  EOS
end
