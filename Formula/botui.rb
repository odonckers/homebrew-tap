# SPDX-License-Identifier: MIT
class Botui < Formula
  desc "Terminal client for botd sessions, tasks and approvals"
  homepage "https://botd.sh/clients/#botui"
  url "https://github.com/odonckers/botui/archive/e0ce1fdf6dbde7258dc4ae39fbbeed6b4c63e336.tar.gz"
  version "0.3.0"
  sha256 "d4fbf080717d4e62ef9b77e7b8e03295c7e45b2b55a00cdaa174944bae49f0f0"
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
