cask "postman-lightweight" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.6"
  sha256 arm:   "df00b3ca6eaef95d17b7be2992738a7a3ccbd86ff6645b024a6e9288de8bc902",
         intel: "37e47f2bb94204970d74d214a8a05c1d4e39d00a8f1f6c30abbd32ef81197f8f"

  url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.0.6/Postman.Lightweight_#{version}_#{arch}.dmg"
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
