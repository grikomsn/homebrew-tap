cask "bleed" do
  version "0.1.0-alpha.14"
  sha256 "e68be045c130da017219fe3bdfee8244f10da7c1336e93efddd0efa2949ad890"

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
