cask "swiftspot" do
  version "1.1.0"
  sha256 "f1c73be0ce21b965fcfa5bdd5e8f19c9d73451b45fcaea7e125f4a3501723620"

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
