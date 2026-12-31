# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.13 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.13 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.13/tongs-0.1.13-aarch64-apple-darwin.tar.gz"
      sha256 "ab9e5aafdaf547eb2c71be0693ed5b116990ece7a996cb2b12a2fc904f448fa4"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.13/tongs-0.1.13-x86_64-apple-darwin.tar.gz"
      sha256 "da7d139c5b04603d00ffa099c97ded99e48613682bdab55403ca3be421009842"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.13/tongs-0.1.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9dc0bd59aa16f374a6d22ca9ff653963b54e4feacb7be0eb347b5ec5da2ac419"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.13/tongs-0.1.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a67aff96a8009d34f753f9a87a56c2b58048b62a94daadcaac9e5730053285d1"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
