cask "zimi" do
  arch arm: "arm64", intel: "x64"

  version "1.16.5"
  sha256 arm:   "31b2c12bae111f076506df622489f7737bd1ef20bf17548b65886b17f762949a",
         intel: "bc6622697a22c035c2bc9687804b927eb2bacac54b5c825451e5402d2a2d4c8e"

  url "https://github.com/epheterson/Zimi/releases/download/v#{version}/Zimi-#{version}-mac-#{arch}.dmg"
  name "Zimi"
  desc "Offline knowledge server for ZIM files"
  homepage "https://github.com/epheterson/Zimi"

  depends_on macos: ">= :ventura"

  app "Zimi.app"

  zap trash: [
    "~/.config/zimi",
    "~/Library/Preferences/io.zosia.zimi.plist",
  ]
end
