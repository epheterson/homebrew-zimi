cask "zimi" do
  arch arm: "arm64", intel: "x64"

  version "1.16.2"
  sha256 arm:   "03b177fafb1509d19f1cf3fd790ac89c8a5e74922a14dff53930b4fb48536498",
         intel: "f66e99195b93b5367802529f690a57a7aace0a8c8c4321c13cfff94fa706511d"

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
