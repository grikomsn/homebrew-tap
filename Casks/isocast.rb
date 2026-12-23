cask "isocast" do
  version "0.0.15"
  sha256 "433c72cbb03e056b8ac1fb6d863565ace3e79d7f94effd4822070f4d072afe85"

  url "https://github.com/anomalyco/isocast/releases/download/v#{version}/Isocast-#{version}-arm64.dmg"
  name "Isocast"
  desc "Screen recorder and streaming app that saves every source as its own file"
  homepage "https://isocast.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Isocast.app"
  binary "#{appdir}/Isocast.app/Contents/MacOS/isocast"

  uninstall quit: [
    "dev.isocast.isocastd",
    "dev.isocast.release",
  ]

  zap trash: [
    "~/Library/Application Support/Isocast",
    "~/Library/Caches/dev.isocast.release",
    "~/Library/HTTPStorages/dev.isocast.release",
    "~/Library/HTTPStorages/dev.isocast.release.binarycookies",
    "~/Library/Logs/Isocast",
    "~/Library/Preferences/dev.isocast.release.plist",
  ]

  caveats <<~EOS
    If you started the virtual camera, remove it before uninstalling:
      isocast vcam remove
  EOS
end
