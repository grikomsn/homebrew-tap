cask "snatch" do
  version "0.5.7"
  sha256 "b7f0f4429987060dc7ca873b23b56b06529752a5f98ae9c247fd2caa38cfcf2d"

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
