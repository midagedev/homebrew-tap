# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.1 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.1 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.1/tongs-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "e6e599d1a782273f444c9f9e241d29bc40b6befc9c1bf42d701bd7131cbbbb9d"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.1/tongs-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "f55df04d93d04398b210910c3e30bf651f86af5bf7424e50aece2799236ea089"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.1/tongs-0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "caaaa022634fca4ca3dd09375110f1ecaa3e4e5c777101bb34602b248e449574"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.1/tongs-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "162f894bcaca78681b24980311727eb72df0543660d46de8fdd60e897b3e45db"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
