cask "smolix" do
  version "1.2.1"
  sha256 "c98f870f5ec4cedc047e4f4c708f658245f909521665ae54baa195a4c69f1e3a"

  url "https://github.com/eosvn/smolix/releases/download/v#{version}/Smolix-#{version}.dmg"
  name "Smolix"
  desc "Smooth scrolling for mouse wheels"
  homepage "https://github.com/eosvn/smolix"

  livecheck do
    url "https://github.com/eosvn/smolix/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Smolix.app"

  uninstall quit: "dev.smolix.Smolix"

  zap trash: [
    "~/Library/Caches/dev.smolix.Smolix",
    "~/Library/HTTPStorages/dev.smolix.Smolix",
    "~/Library/HTTPStorages/dev.smolix.Smolix.binarycookies",
    "~/Library/Preferences/dev.smolix.Smolix.plist",
  ]
end
