cask "liteclient" do
  arch arm: "aarch64", intel: "x64"

  version "1.7.4"
  sha256 arm:   "b82fe7f58e7e34ca70960409470dbd28f2aeafebcfc3a0f641c60cde00fe3f03",
         intel: "5f82d3d2976c75aa4593d3651124bc8f305538093597ddeacacc28de449dab2c"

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
