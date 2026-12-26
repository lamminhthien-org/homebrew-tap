class Liteclient < Formula
  desc "Unofficial lightweight desktop GUI wrapper for Postman CLI built with Tauri v2 and Rust"
  homepage "https://github.com/lamminhthien-org/liteclient"
  version "1.7.3"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/lamminhthien-org/liteclient/releases/download/v#{version}/LiteClient_#{version}_amd64.AppImage"
      sha256 "9373fb5f88ddf106a3de5eaf997138dcaab0b4d171771c3696e215ee7fd0deb4"
    end

    on_arm do
      url "https://github.com/lamminhthien-org/liteclient/releases/download/v#{version}/LiteClient_#{version}_aarch64.AppImage"
      sha256 "0d5dad32f4a4865bcd6b8385f647ef46bd38feeae0224000c66215d9fc0f122b"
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
