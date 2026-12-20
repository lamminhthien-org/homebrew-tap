class PostmanLightweight < Formula
  desc "Lightweight Tauri wrapper for Postman Web with a native Rust localhost/CORS proxy bridge"
  homepage "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri"
  version "1.4.2"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v#{version}/Postman.Lightweight_#{version}_amd64.AppImage"
      sha256 "0572ffddfb7e5e4f8ce19830174b5a98c5b15bdf338a65853896ad9e199d8428"
    end

    on_arm do
      url "https://github.com/lamminhthien-org/postman-lightweight-rust-tauri/releases/download/v#{version}/Postman.Lightweight_#{version}_aarch64.AppImage"
      sha256 "b43ad7ee9f4f95df583590b5ea04ab1dbd69eac104a23571f014c5091ae18d6d"
    end
  end

  def install
    appimage = Dir["*.AppImage"].first
    chmod 0755, appimage
    libexec.install appimage => "postman-lightweight.AppImage"
    (bin/"postman-lightweight").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/postman-lightweight.AppImage" "$@"
    EOS
  end

  def caveats
    <<~EOS
      On macOS, install the desktop app via Cask instead:
        brew install --cask lamminhthien-org/tap/postman-lightweight
    EOS
  end

  test do
    assert_predicate libexec/"postman-lightweight.AppImage", :exist?
    assert_predicate bin/"postman-lightweight", :executable?
  end
end
