class GitStudio < Formula
  desc "Fast, cross-platform Git client built with Rust & Tauri v2"
  homepage "https://github.com/lamminhthien-org/git_studio_rust_tauri"
  version "1.1.11"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/lamminhthien-org/git_studio_rust_tauri/releases/download/v#{version}/Git-Studio_#{version}_linux_amd64.AppImage"
      sha256 "6a9cd1348eab59f5297425157ec57fe0a61dacd347109391358982fd879a7846"
    end

    on_arm do
      url "https://github.com/lamminhthien-org/git_studio_rust_tauri/releases/download/v#{version}/Git-Studio_#{version}_linux_arm64.AppImage"
      sha256 "a019c9cbfc272473072c5b737a166e2328cdb5004fe7e4a29b789e6809007686"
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
