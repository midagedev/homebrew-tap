# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.4 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.4 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.4/tongs-0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "2dce29f8018a650c2b12542245a4b00eb07193f17892342e4b4ffc20b8793e7d"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.4/tongs-0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "80c1ad36fb724edfe2b9a6b92db483436ffdcba42a578f53ba8fc34b596b9eeb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.4/tongs-0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ea1b8d972063d21c75d2edefdc653e3c26e5142a662ef42b8cac85c887091f3"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.4/tongs-0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d68e7820054425154e62e082e188ba8c1c4895e2afca0b813ec188c7a6891e6"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
