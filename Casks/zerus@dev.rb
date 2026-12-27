cask "zerus@dev" do
  version "0.51.1-dev.6501"
  sha256 "f120f6369b54a04fdf5665f23fd03f1b3ac5bf0356207e5b54870ea04fad3c7f"

  url "https://zerus.dev/downloads/dev-desktop-52142375199/zerus-#{version}-macos-arm64.zip"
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
