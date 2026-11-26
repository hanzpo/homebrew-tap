cask "swiftspot" do
  version "1.2.0"
  sha256 "723627eff12985631373ae365b72077253e479cef301bb8855af5ecee24b191d"

  url "https://github.com/hanzpo/swiftspot/releases/download/v#{version}/SwiftSpot-#{version}.zip"
  name "SwiftSpot"
  desc "Native Spotify client"
  homepage "https://github.com/hanzpo/swiftspot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "SwiftSpot.app"

  zap trash: [
    "~/Library/Application Support/com.hanzpo.swiftspot",
    "~/Library/Caches/com.hanzpo.swiftspot",
  ]
end
