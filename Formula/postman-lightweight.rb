class PostmanLightweight < Formula
  desc "Lightweight Tauri wrapper for Postman Web with a native Rust localhost/CORS proxy bridge"
  homepage "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri"
  version "1.4.1"

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.4.1/Postman.Lightweight_1.4.1_aarch64.AppImage"
      sha256 "e07166495efcfbff35f85a26e014a0cd6ac94f29f18bface67e899db4416d9f6"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.4.1/Postman.Lightweight_1.4.1_amd64.AppImage"
      sha256 "00bf0ae162d86b904b43ed06b464787f8354937384e04d64750b8704831f0425"
    end
  end

  def install
    appimage = Dir["*.AppImage"].first
    chmod 0755, appimage
    bin.install appimage => "postman-lightweight"
  end

  def caveats
    <<~EOS
      On macOS, install the desktop app via Cask instead:
        brew install --cask lamminhthien-org/tap/postman-lightweight
    EOS
  end

  test do
    assert_predicate bin/"postman-lightweight", :executable?
  end
end
