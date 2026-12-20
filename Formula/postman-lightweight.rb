class PostmanLightweight < Formula
  desc "Lightweight Tauri wrapper for Postman Web with a native Rust localhost/CORS proxy bridge"
  homepage "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri"
  version "1.4.0"

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.4.0/Postman.Lightweight_1.4.0_aarch64.AppImage"
      sha256 "536c523a903d38d16017429bbae03f6575f8ce5f0b067bbb99e9907f07cc2e5a"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v1.4.0/Postman.Lightweight_1.4.0_amd64.AppImage"
      sha256 "4b709273c51cd2c950bbefb66a44f4a3b4a8a128c2684fba9a46c3ba67d78c28"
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
