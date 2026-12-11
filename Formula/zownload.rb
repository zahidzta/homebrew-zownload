# SPDX-License-Identifier: GPL-3.0-or-later
# SPDX-FileCopyrightText: 2026 zahidzta

class Zownload < Formula
  desc "Minimal CLI for downloading video and audio"
  homepage "https://github.com/zahidzta/zownload_application"
  version "1.1.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/zahidzta/zownload_application/releases/download/cli-v1.1.0/zownload-cli-macos-arm64.tar.gz"
      sha256 "d0735e6d03ec4f47e6c12ae157c690e1c59c3b4bb7ca1681c1a5f883a863922d"
    end

    on_intel do
      url "https://github.com/zahidzta/zownload_application/releases/download/cli-v1.1.0/zownload-cli-macos-x64.tar.gz"
      sha256 "ee0f738ef4ec68538089c9bf669bbd5c906465977743566561f544290d727b0a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zahidzta/zownload_application/releases/download/cli-v1.1.0/zownload-cli-linux-x64.tar.gz"
      sha256 "8deb70de741b764fd00af269290b960e2cd0247add9af1fbd032f47d2684d4b3"
    end
  end

  def install
    bin.install "zownload"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zownload --version")
  end
end
