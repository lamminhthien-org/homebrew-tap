cask "liteclient" do
  arch arm: "aarch64", intel: "x64"

  version "1.7.1"
  sha256 arm:   "cef46e2152aa8502342de24fae94a95e859ba65dc6a2d15298d37aa4a8e54cf5",
         intel: "b11e2a899b007a406b6391efbb08f158c7f4b406e6c579439e9b90747ebd6756"

  url "https://github.com/lamminhthien-org/liteclient/releases/download/v#{version}/LiteClient_#{version}_#{arch}.dmg"
  name "LiteClient"
  desc "Unofficial lightweight desktop GUI wrapper for Postman CLI built with Tauri v2 and Rust"
  homepage "https://github.com/lamminhthien-org/liteclient"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "LiteClient.app"

  zap trash: [
    "~/Library/Application Support/com.thienlam.liteclient",
    "~/Library/Caches/com.thienlam.liteclient",
    "~/Library/Preferences/com.thienlam.liteclient.plist",
    "~/Library/Saved Application State/com.thienlam.liteclient.savedState",
  ]
end
