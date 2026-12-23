cask "local-dev-services" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.0"
  sha256 arm:   "44575aade57741c5213098782906356abd12c039cfbf07e5d4621bc61297b9f5",
         intel: "c82565f9aa4b5e4f3ddbdcb22e9faa1473fa3c2f98e2dff2b8b6f2b7263c5e75"

  url "https://github.com/lamminhthien-org/local-dev-services/releases/download/v#{version}/Local-Dev-Services_0.1.0_macos_#{arch}.dmg"
  name "Local Dev Services"
  desc "Cross-platform local development service manager without Docker or root privileges"
  homepage "https://github.com/lamminhthien-org/local-dev-services"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Local Dev Services.app"

  zap trash: [
    "~/Library/Application Support/dev.localdevservices.app",
    "~/Library/Caches/dev.localdevservices.app",
    "~/Library/Preferences/dev.localdevservices.app.plist",
    "~/Library/Saved Application State/dev.localdevservices.app.savedState",
  ]
end
