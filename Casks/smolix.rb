cask "smolix" do
  version "1.1.0"
  sha256 "ca4faeeedc9188d6f38775ce8bd0643696c5631d4b739a99ecdef76993ad5f45"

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
