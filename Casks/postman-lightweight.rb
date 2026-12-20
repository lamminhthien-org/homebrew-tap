cask "postman-lightweight" do
  arch arm: "aarch64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "82d12b3ff96154b177c393b6b2634188f43348fde5749f4c11de895c81d71da4",
         intel: "be52c4cf05f1ef4350590948bd68554b2b4630738fb28fe959e76d4f88145f5a"

  url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.2.0/Postman.Lightweight_#{version}_#{arch}.dmg"
  name "Postman Lightweight"
  desc "Lightweight Tauri wrapper for Postman Web with a native Rust localhost/CORS proxy bridge"
  homepage "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Postman Lightweight.app"

  zap trash: [
    "~/Library/Application Support/com.thienlam.postman-lightweight",
    "~/Library/Caches/com.thienlam.postman-lightweight",
    "~/Library/Preferences/com.thienlam.postman-lightweight.plist",
    "~/Library/Saved Application State/com.thienlam.postman-lightweight.savedState",
  ]
end
