cask "enquadre" do
  arch arm: "arm64", intel: "x64"

  version "0.1.22"
  sha256 arm:   "58a0eb0654e92a92b917c5cccfcfec80241d36f62a888f78b2c8ead94d2f10ff",
         intel: "b317f608673fdf7cdeac43f6c651e422bfb035a1a02699d56a45da9072667f6f"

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
