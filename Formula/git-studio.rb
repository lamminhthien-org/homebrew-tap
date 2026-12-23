class GitStudio < Formula
  desc "Fast, cross-platform Git client built with Rust & Tauri v2"
  homepage "https://github.com/lamminhthien-org/git_studio_rust_tauri"
  version "1.1.12a"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/lamminhthien-org/git_studio_rust_tauri/releases/download/v#{version}/Git-Studio_1.1.12_linux_amd64.AppImage"
      sha256 "420c460a3e3158b8eb5b0789a8ee617da69ac5dd9a39e81f246332edbe1b6888"
    end

    on_arm do
      url "https://github.com/lamminhthien-org/git_studio_rust_tauri/releases/download/v#{version}/Git-Studio_1.1.12_linux_arm64.AppImage"
      sha256 "d83af8408a89072ee138bc1ffbfcb8aebd43f7eae929ab3c90652da933be4a45"
    end
  end

  def install
    appimage = Dir["Git-Studio_*.AppImage"].first
    chmod 0755, appimage
    libexec.install appimage => "git-studio.AppImage"
    (bin/"git-studio").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/git-studio.AppImage" "$@"
    EOS
  end

  test do
    assert_predicate libexec/"git-studio.AppImage", :exist?
    assert_predicate bin/"git-studio", :executable?
  end
end
