cask "snatch" do
  version "0.6.0"
  sha256 "ac6c294681f8899e89fa0195b84ea6b2d55a2bddeb9332b432b15ece4fda41c2"

  url "https://github.com/pmndre/snatch/releases/download/v#{version}/Snatch-#{version}-universal.zip"
  name "Snatch"
  desc "Application firewall, encrypted DNS proxy and WireGuard VPN"
  homepage "https://github.com/pmndre/snatch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Snatch.app"

  uninstall quit: "dev.drcmda.snatch"

  zap trash: [
    "~/.config/snatch",
    "~/Library/Caches/dev.drcmda.snatch",
    "~/Library/HTTPStorages/dev.drcmda.snatch",
    "~/Library/Preferences/dev.drcmda.snatch.plist",
  ]

  caveats <<~EOS
    Open Snatch after installing or upgrading: it installs and updates its
    system extension at launch.

    Before uninstalling, remove the system extension from Snatch's own menu.
  EOS
end
