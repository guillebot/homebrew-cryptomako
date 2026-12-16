cask "cryptomako" do
  version "1.2.11"
  sha256 "c4b39930febde7f9e711aa8b4479c3bdc85bdc314d17c1d20bcec6d2330f1620"

  url "https://github.com/guillebot/cryptomako/releases/download/v#{version}/CryptoMako-#{version}.dmg"
  name "CryptoMako"
  desc "Cryptomator format-8 vault over S3-compatible storage"
  homepage "https://github.com/guillebot/cryptomako"

  # There can be a notable gap between when a version is tagged and a
  # corresponding release is created, so we check the "latest" release instead
  # of the Git tags.
  livecheck do
    url :url
    strategy :github_latest
  end

  # Optional "Sync volume" uses macFUSE; the app itself launches without it (weak-linked).
  depends_on cask: "macfuse"
  depends_on macos: :sonoma

  app "CryptoMako.app"

  uninstall quit: "net.gschimmel.cryptomako"

  zap trash: [
    "~/.config/cryptomako",
    "~/Library/Caches/cryptomako",
    "~/Library/Caches/net.gschimmel.cryptomako",
    "~/Library/Containers/net.gschimmel.cryptomako",
    "~/Library/Containers/net.gschimmel.cryptomako.FileProvider",
    "~/Library/Group Containers/group.net.gschimmel.cryptomako",
    "~/Library/Group Containers/H4K6YW7MQM.group.net.gschimmel.cryptomako",
    "~/Library/HTTPStorages/cryptomako",
    "~/Library/HTTPStorages/net.gschimmel.cryptomako",
    "~/Library/Preferences/net.gschimmel.cryptomako.plist",
  ]

  caveats <<~EOS
    CryptoMako installs macFUSE (cask "macfuse") for its optional Sync volume.
    macFUSE needs its system extension allowed once in:
      System Settings > Privacy & Security
    CryptoMako's Finder vaults (File Provider) work without it.
  EOS
end
