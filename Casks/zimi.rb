cask "zimi" do
  arch arm: "arm64", intel: "x64"

  version "1.16.3"
  sha256 arm:   "aa62a182e85d91c01bfde283a717b5e0069dfa7df5759ebf21f58bfc19be3377",
         intel: "53a4b4609be323ac98b1ee492b29e0557ec47d2237439c6a7748969907104ad0"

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
