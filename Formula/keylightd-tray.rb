# typed: false
# frozen_string_literal: true

class KeylightdTray < Formula
  desc "System tray application for controlling Key Lights via keylightd"
  homepage "https://github.com/jmylchreest/keylightd"
  version "0.2.2"
  license "MIT"

  on_macos do
    url "https://github.com/jmylchreest/keylightd/releases/download/v0.2.2/keylightd-tray_0.2.2_darwin_universal.tar.gz"
    sha256 "8c6105dc25bc58b10b1692caa943ac12caa936a908c11f359e309f3f1ddb7d57"

    resource "sbom" do
      url "https://github.com/jmylchreest/keylightd/releases/download/v0.2.2/keylightd-tray_0.2.2_darwin_universal_sbom.spdx.json"
      sha256 "d825f0e807b620381ee0796cdbf01f63f0e834a5248c939dae34b27245e52497"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jmylchreest/keylightd/releases/download/v0.2.2/keylightd-tray_0.2.2_linux_amd64.tar.gz"
      sha256 "45a8abb4436a4f028b236aa65b887cf46954a31ce95309ca8c7e747f914eaa45"

      resource "sbom" do
        url "https://github.com/jmylchreest/keylightd/releases/download/v0.2.2/keylightd-tray_0.2.2_linux_amd64_sbom.spdx.json"
        sha256 "e9b0b34dddf4f0a691eced5d11267393ba5ee6919cec78f671f5659e89982db3"
      end
    end
    on_arm do
      url "https://github.com/jmylchreest/keylightd/releases/download/v0.2.2/keylightd-tray_0.2.2_linux_arm64.tar.gz"
      sha256 "1406ef49250cbaff67997f473b36b2667a74d3d51dcf38acac854685dd9fc236"

      resource "sbom" do
        url "https://github.com/jmylchreest/keylightd/releases/download/v0.2.2/keylightd-tray_0.2.2_linux_arm64_sbom.spdx.json"
        sha256 "b5d290a1f3dfd0bb3ace246c760a39059161f6fdf5c4cb0e5622ce30d1337736"
      end
    end
  end

  on_linux do
    depends_on "gtk+3"
    depends_on "webkit2gtk"
  end

  def install
    if OS.mac?
      prefix.install "keylightd-tray.app"
      bin.write_exec_script "#{prefix}/keylightd-tray.app/Contents/MacOS/keylightd-tray"
    else
      bin.install "keylightd-tray"
    end

    resource("sbom").stage do
      (share/"doc/keylightd-tray").install Dir["*.spdx.json"].first => "sbom.spdx.json"
    end
  end

  test do
    system "#{bin}/keylightd-tray", "--version"
  end

  def caveats
    <<~EOS
      keylightd-tray has been installed!

      This is a system tray application for controlling Key Lights.
      It requires keylightd to be running.

      To start:
        keylightd-tray
    EOS
  end
end
