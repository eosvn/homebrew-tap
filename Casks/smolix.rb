cask "smolix" do
  version "1.2.0"
  sha256 "9480fce54adf0b3fb79debf8c0867d138aa406a15f22d51cf5acd0bf1a833797"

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
