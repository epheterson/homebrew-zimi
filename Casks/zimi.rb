cask "zimi" do
  arch arm: "arm64", intel: "x64"

  version "1.16.4"
  sha256 arm:   "1fd674567c76cc115f05f3b80aebbed0947f2832bb406abef05c1f0eb0187c53",
         intel: "e48f1044d3312149b60e84b861cd399febeb8fcb2e1f8857341467e58583f625"

  url "https://github.com/epheterson/Zimi/releases/download/v#{version}/Zimi-#{version}-mac-#{arch}.dmg"
  name "Zimi"
  desc "Offline knowledge server for ZIM files"
  homepage "https://github.com/epheterson/Zimi"

  depends_on macos: ">= :ventura"

  app "Zimi.app"

  zap trash: [
    "~/.config/zimi",
    "~/Library/Preferences/com.epheterson.zimi.plist",
  ]
end
