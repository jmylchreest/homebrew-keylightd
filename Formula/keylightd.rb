# typed: false
# frozen_string_literal: true

class Keylightd < Formula
  desc "Daemon and CLI tool for managing HTTP-based Key Lights, including Elgato models"
  homepage "https://github.com/jmylchreest/keylightd"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jmylchreest/keylightd/releases/download/v0.2.2/keylightd_0.2.2_darwin_amd64.tar.gz"
      sha256 "6ddf1f70275cbf903ceed7875910eacfee39ad0f6d4c3b7bf7937eaba017e24c"

      resource "sbom" do
        url "https://github.com/jmylchreest/keylightd/releases/download/v0.2.2/keylightd_0.2.2_darwin_amd64_sbom.spdx.json"
        sha256 "9e184638f778c4038deeda07bd607687b9460ce197c53ecb6f211c17946dc2a0"
      end
    end
    on_arm do
      url "https://github.com/jmylchreest/keylightd/releases/download/v0.2.2/keylightd_0.2.2_darwin_arm64.tar.gz"
      sha256 "a2d15a8c3646c8eb5df0da468ab1c30d0648b1c7c215e4321937f1bed7825d6e"

      resource "sbom" do
        url "https://github.com/jmylchreest/keylightd/releases/download/v0.2.2/keylightd_0.2.2_darwin_arm64_sbom.spdx.json"
        sha256 "3b0365dcc4e338e828c5255777a36e2d85f12fa2efdc8138ebb9fd9a95f6eb28"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jmylchreest/keylightd/releases/download/v0.2.2/keylightd_0.2.2_linux_amd64.tar.gz"
      sha256 "3316373b63d9040dcacffcb2547435efc4a2961bca2ae134d5dfae0e42dc8a44"

      resource "sbom" do
        url "https://github.com/jmylchreest/keylightd/releases/download/v0.2.2/keylightd_0.2.2_linux_amd64_sbom.spdx.json"
        sha256 "d9bae5e72ec1fc4d0d29f1e8125a9f212c3a20456253551cf04eca24e210a185"
      end
    end
    on_arm do
      url "https://github.com/jmylchreest/keylightd/releases/download/v0.2.2/keylightd_0.2.2_linux_arm64.tar.gz"
      sha256 "f214443f3a306c79d4059398be316221b3aed8dfdee0f2d0c894086aa67c697f"

      resource "sbom" do
        url "https://github.com/jmylchreest/keylightd/releases/download/v0.2.2/keylightd_0.2.2_linux_arm64_sbom.spdx.json"
        sha256 "4c0d62d1db7598f7a62d65235416604656062989bbecae78064152f3a2aef1df"
      end
    end
  end

  def install
    bin.install "keylightd"
    bin.install "keylightctl"

    resource("sbom").stage do
      (share/"doc/keylightd").install Dir["*.spdx.json"].first => "sbom.spdx.json"
    end
  end

  service do
    run bin/"keylightd"
    keep_alive true
    restart_delay 5
    process_type :background
    run_type :immediate
  end

  test do
    system "#{bin}/keylightd", "-h"
    system "#{bin}/keylightctl", "version"
  end

  def caveats
    <<~EOS
      keylightd daemon has been installed!

      To start keylightd manually:
        keylightd

      To start automatically with Homebrew services:
        brew services start keylightd

      To stop the service:
        brew services stop keylightd

      To restart the service:
        brew services restart keylightd

      To check service status:
        brew services list | grep keylightd

      Once started, control your lights with:
        keylightctl light list
        keylightctl --help

      Configuration will be created at: ~/.config/keylightd/
      Service logs will be written to: $(brew --prefix)/var/log/keylightd.log
    EOS
  end
end
