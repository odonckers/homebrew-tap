# SPDX-License-Identifier: MIT
class BotdMem < Formula
  desc "Local Markdown memory server for botd"
  homepage "https://botd.sh/architecture/#memd"
  url "https://github.com/odonckers/memd/archive/08adc3d6d0cdd347f2790f8545426431956710a2.tar.gz"
  version "0.1.0"
  sha256 "648575868a6e6114df136c854dec5dd3deabecef895dd413e191abce3db12a39"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
    man1.install Dir["man/man1/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/botd-mem --version")
    assert_match "memory.sock", shell_output("#{bin}/botd-mem paths")
  end
end
