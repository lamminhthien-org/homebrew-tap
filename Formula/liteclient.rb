class Liteclient < Formula
  desc "Unofficial lightweight desktop GUI wrapper for Postman CLI built with Tauri v2 and Rust"
  homepage "https://github.com/lamminhthien-org/liteclient"
  version "1.7.2"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/lamminhthien-org/liteclient/releases/download/v#{version}/LiteClient_#{version}_amd64.AppImage"
      sha256 "45e59fcecaa8afdfa6c8b7938c4a43a66f0c98a3918b3730b30cf9ee067e6e4a"
    end

    on_arm do
      url "https://github.com/lamminhthien-org/liteclient/releases/download/v#{version}/LiteClient_#{version}_aarch64.AppImage"
      sha256 "49a887d1218dea19d554c4e0e1e894825dc1ff71eaa4db6270c65cf6c6ff4c39"
    end
  end

  def install
    appimage = Dir["*.AppImage"].first
    chmod 0755, appimage
    libexec.install appimage => "liteclient.AppImage"
    (bin/"liteclient").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/liteclient.AppImage" "$@"
    EOS
  end

  def caveats
    <<~EOS
      On macOS, install the desktop app via Cask instead:
        brew install --cask lamminhthien-org/tap/liteclient
    EOS
  end

  test do
    assert_predicate libexec/"liteclient.AppImage", :exist?
    assert_predicate bin/"liteclient", :executable?
  end
end
