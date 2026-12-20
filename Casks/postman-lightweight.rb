cask "postman-lightweight" do
  arch arm: "aarch64", intel: "x64"

  version "1.4.0"
  sha256 arm:   "6a21888aa5cf5e6a11033b912bd13ba0d85d5242342ee0d8595ee613c6430426",
         intel: "b3fa05b07e600c7a7ffdcd69c350569579052d741153f44ae56c51242e2fedf6"

  url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v#{version}/Postman.Lightweight_#{version}_#{arch}.dmg"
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
