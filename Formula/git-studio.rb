class GitStudio < Formula
  desc "Fast, cross-platform Git client built with Rust & Tauri v2"
  homepage "https://github.com/lamminhthien-org/git_studio_rust_tauri"
  version "1.1.18"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/lamminhthien-org/git_studio_rust_tauri/releases/download/v#{version}/Git-Studio_#{version}_linux_amd64.AppImage"
      sha256 "3428c813509aab7208a08213527e83a3afd842647759848c6e047d3ef987e3d5"
    end

    on_arm do
      url "https://github.com/lamminhthien-org/git_studio_rust_tauri/releases/download/v#{version}/Git-Studio_#{version}_linux_arm64.AppImage"
      sha256 "bf895adc41aff6d74b22875f77ab18edf527c9d421a823067f9acc3ef39a0614"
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
