cask "bleed" do
  version "0.1.0-alpha.15"
  sha256 "2e228f4a5c613df5680053cf77e3c7afcd20d0903b1bfeb54c1ade18b41a3bb6"

  url "https://github.com/anomalyco/bleed/releases/download/v#{version}/Bleed-macos-arm64.zip"
  name "Bleed"
  desc "Design tool for layout, photo editing, shaders and code"
  homepage "https://bleed.build/"

  # Every release so far is marked as a pre-release, which `:github_latest` skips.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-(?:alpha|beta|rc)\.\d+)?)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Bleed.app"
  binary "#{appdir}/Bleed.app/Contents/Helpers/bleed"

  uninstall quit: "build.bleed.desktop"

  zap trash: "~/Library/Application Support/Bleed"
end
