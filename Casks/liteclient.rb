cask "liteclient" do
  arch arm: "aarch64", intel: "x64"

  version "1.7.3"
  sha256 arm:   "fe38207fc127b368e00f7189a8b6c82bf98c40ba4bf238ae43874a1053069e2f",
         intel: "7a1b6903c179031c9dfed871b1c73506e9227d668d9f76fa65fbe2a182d73bda"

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
