# SPDX-License-Identifier: MIT
class Botui < Formula
  desc "Terminal client for botd sessions, tasks and approvals"
  homepage "https://botd.sh/clients/#botui"
  url "https://github.com/odonckers/botui/archive/d75f1ab4ab305d99b033b942aa3c18ce461c660d.tar.gz"
  version "0.3.0"
  sha256 "10ed23ee87dbd67b43322205b1236d277677a36055d2a2ba7be47a9fc6cc2fd3"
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
