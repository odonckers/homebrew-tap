# SPDX-License-Identifier: MIT
class Botui < Formula
  desc "Terminal client for botd sessions, tasks and approvals"
  homepage "https://botd.sh/clients/#botui"
  url "https://github.com/odonckers/botui/archive/bc7da843aed557f3c8e0db00f6c727f45e9f6916.tar.gz"
  version "0.3.0"
  sha256 "8cd9a7e4d95db4a800cc7c2a681aeb4b1641396e21c45c45b927c7143aba3f2c"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
    man1.install Dir["man/man1/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/botui --version")
    assert_match "attach", shell_output("#{bin}/botui --help")
  end
end
