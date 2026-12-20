cask "postman-lightweight" do
  arch arm: "aarch64", intel: "x64"

  version "1.4.1"
  sha256 arm:   "d946d14d7524a52ce1efff2daaddf0dbb4082ded9e1e53457446c175dacbceb4",
         intel: "bd295b0f15c2a544b45c16c7abcd37fc30f62e1374dad4f31345e3963ce7dcf5"

  url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.4.1/Postman.Lightweight_#{version}_#{arch}.dmg"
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
