cask "enquadre" do
  arch arm: "arm64", intel: "x64"

  version "0.1.21"
  sha256 arm:   "a749ac5b4cc60f26e74b85530973348a96c93092bf0c09d6b73647116fbb10e2",
         intel: "d314da41c0765359b6492dcbdc7e5c0f722e7ad382bb85db5abc635d85833cd7"

  url "https://github.com/Microck/enquadre/releases/download/v#{version}/enquadre-#{version}-macos-#{arch}.dmg"
  name "Enquadre"
  desc "Screenshot tool with annotation and offline text recognition"
  homepage "https://enquadre.micr.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Enquadre.app"

  uninstall quit: "dev.micr.enquadre"

  # The login item is only removed here: `uninstall` also runs on upgrades.
  zap launchctl: "dev.micr.enquadre",
      trash:     [
        "~/Library/Application Support/Enquadre",
        "~/Library/Caches/Enquadre",
        "~/Library/LaunchAgents/dev.micr.enquadre.plist",
      ]
end
