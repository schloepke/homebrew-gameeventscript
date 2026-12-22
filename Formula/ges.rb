# Copyright 2026 Stephan Schlöpke
# SPDX-License-Identifier: Apache-2.0

class Ges < Formula
  desc "Portable, event-driven scripting language CLI"
  homepage "https://gameeventscript.org"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/schloepke/GameEventScript/releases/download/0.7.0/ges-swift-0.7.0-osx-arm64.tar.gz"
      sha256 "83c1e0bc6f693b696ec63513ff557b44f5e50af8959b7bb087d73e0eeaa138a6"
    end
    on_intel do
      url "https://github.com/schloepke/GameEventScript/releases/download/0.7.0/ges-swift-0.7.0-osx-x64.tar.gz"
      sha256 "4e0940fbaf86d7dbbd0b49c6aa16c508de1a86e8d76c335ed43aad64da82261e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schloepke/GameEventScript/releases/download/0.7.0/ges-swift-0.7.0-linux-arm64.tar.gz"
      sha256 "4954ad4f11fb4322992a31e17e5c86e70bbe0e8a861ef11dac9d9374afbdefaa"
    end
    on_intel do
      url "https://github.com/schloepke/GameEventScript/releases/download/0.7.0/ges-swift-0.7.0-linux-x64.tar.gz"
      sha256 "8be092cb7ba43f75e68cc62bad3981a3af91f8f0b092d035da220cd2f9603333"
    end
  end

  def install
    bin.install "bin/ges"
    pkgshare.install "LICENSE", "README.md", "build-info.json"
    pkgshare.install "licenses" if File.directory?("licenses")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ges --version")
    (testpath/"hello.ges").write <<~GES
      on Main(args) { emit ConsoleOut("homebrew-ok") }
    GES
    system bin/"ges", "check", testpath/"hello.ges", "--quiet"
    assert_equal "homebrew-ok\n", shell_output("#{bin}/ges run #{testpath}/hello.ges --quiet")
  end
end
