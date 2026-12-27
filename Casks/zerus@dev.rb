cask "zerus@dev" do
  version "0.51.1-dev.6506"
  sha256 "f210ce32632e678f6d1b7890ee10929d0b5f06c1d6ce394eaf97b1b3ec18da41"

  url "https://zerus.dev/downloads/dev-desktop-52146826482/zerus-#{version}-macos-arm64.zip"
  name "Zerus Dev"
  desc "Verified main build of the ADE for working with a fleet of AI coding agents"
  homepage "https://zerus.dev/"

  conflicts_with cask: [
    "zerus",
    "zerus@nightly",
  ]
  depends_on arch: :arm64
  depends_on formula: "tmux"
  depends_on macos: :sonoma

  app "Zerus.app"
  binary "#{appdir}/Zerus.app/Contents/MacOS/hgs"
  binary "#{appdir}/Zerus.app/Contents/Resources/bin/zerus-setup"

  caveats <<~EOS
    On first install, run zerus-setup without sudo before opening Zerus.
    It registers the desktop service, SSH command and Keychain bridge.
    For normal upgrades, quit and reopen Zerus. Skip setup and removal.
    If sessions are paused, choose Settings > Background service > Resume background work.
    Optional: zerus-setup --autostart --workers
    Before uninstalling: zerus-setup --remove
    This channel follows verified main builds. To switch to nightly:
      brew uninstall --cask zerus@dev && brew install --cask ufna/zerus/zerus@nightly
  EOS
end
