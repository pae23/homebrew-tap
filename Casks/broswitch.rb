cask "broswitch" do
  version "1.0.0,14"
  sha256 "74aad5e53249d2c0c174177a254175ecd102789f6fda82f053c2cdb7c6559450"

  url "https://broswitch.com/beta/BroSwitch-#{version.csv.first}-#{version.csv.second}.dmg"
  name "BroSwitch"
  desc "Open every link in the right browser and profile"
  homepage "https://broswitch.com/"

  livecheck do
    url "https://broswitch.com/beta/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Broswitch.app"

  uninstall quit: "com.e8s.broswitch"

  zap trash: [
    "~/Library/Application Scripts/com.e8s.broswitch.share",
    "~/Library/Application Scripts/com.e8s.broswitch.share-pick",
    "~/Library/Application Support/Broswitch",
    "~/Library/Caches/broswitch",
    "~/Library/Caches/com.e8s.broswitch",
    "~/Library/Containers/com.e8s.broswitch.share",
    "~/Library/Containers/com.e8s.broswitch.share-pick",
    "~/Library/HTTPStorages/broswitch",
    "~/Library/HTTPStorages/com.e8s.broswitch",
    "~/Library/Preferences/com.e8s.broswitch.plist",
    "~/Library/WebKit/com.e8s.broswitch",
  ]
end
