# SPDX-License-Identifier: MIT
class Botui < Formula
  desc "Terminal client for botd sessions, tasks and approvals"
  homepage "https://botd.sh/clients/#botui"
  url "https://github.com/odonckers/botui/archive/f65927dd875de22f4e6a5f935b680529adfca313.tar.gz"
  version "0.3.0"
  sha256 "ee84637fefce0309faaba0953fb5acd762fba8019b055d0cd487a91aa5d4a1f4"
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
