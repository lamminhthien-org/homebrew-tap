cask "git-studio" do
  arch arm: "arm64", intel: "amd64"

  version "1.1.18"
  sha256 arm:   "7da74dc45c0894c3d7b5d88f32adb89d1021f14397087f49ed80af0787bcf8b3",
         intel: "638d2393441e1bb08fa0f391b017154c2cd93766e5473f3164e7fdcbedb857d5"

  url "https://github.com/lamminhthien-org/git_studio_rust_tauri/releases/download/v#{version}/Git-Studio_#{version}_macos_#{arch}.dmg"
  name "Git Studio"
  desc "Fast, cross-platform Git client built with Rust & Tauri v2"
  homepage "https://github.com/lamminhthien-org/git_studio_rust_tauri"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Git Studio.app"

  zap trash: [
    "~/Library/Application Support/com.gitstudio.mac",
    "~/Library/Caches/com.gitstudio.mac",
    "~/Library/Preferences/com.gitstudio.mac.plist",
    "~/Library/Saved Application State/com.gitstudio.mac.savedState",
  ]
end
