cask "isocast" do
  version "0.0.11"
  sha256 "6f4e2d852b8c1e7b8a4692cdb3b6f074783a1274caa394c390a899b14309451e"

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
