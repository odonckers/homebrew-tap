# SPDX-License-Identifier: MIT
class Botui < Formula
  desc "Terminal client for botd sessions, tasks and approvals"
  homepage "https://botd.sh/clients/#botui"
  url "https://github.com/odonckers/botui/archive/d6b2fdd8eb33458ae8814041c808910ae9e874f2.tar.gz"
  version "0.3.0"
  sha256 "7a478d97d705a869b28c3cd2b9bb41b1e21c670260e68ba3ebad7ec0813dbf07"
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
