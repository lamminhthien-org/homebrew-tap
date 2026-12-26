cask "liteclient" do
  arch arm: "aarch64", intel: "x64"

  version "1.7.2"
  sha256 arm:   "3ab64d02f65e40ec122b7dc52364dda0568b70a70d5718ae58cfa9a88fbcf276",
         intel: "896ad8e7b83d4541161999bd149e5cd122c2e786fc5e94a97625feea4eb5ad5d"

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
