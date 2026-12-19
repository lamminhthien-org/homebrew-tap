cask "postman-lightweight" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.2"
  sha256 arm:   "10372833399788b59843ac6b644689fea43eb90bcd121091313ad1406267e12d",
         intel: "48758d64c5dbfabbc860c3e38646f5333c3163634067fb18db89a8c994abd886"

  url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.0.2/Postman.Lightweight_#{version}_#{arch}.dmg"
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
