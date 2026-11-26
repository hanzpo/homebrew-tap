cask "swiftspot" do
  version "1.2.1"
  sha256 "781db7f6ef287d91cf48a120331dcae17d29fdc1641640c79edb966eeb746955"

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
