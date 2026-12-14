# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.3 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.3 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.3/tongs-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "c94e7d315cb7588cbbc0bb1a56606fdf55ea40630473a6fe0e71f542089253a1"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.3/tongs-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "a2e88f92758e5b8c646d06d65a7c0c470b2f45cc26e19b7d9ebf8afe5fd46c6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.3/tongs-0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "78bc4f6e74fc91c0aaa6f156bdc97585b94e9cc64f982b3c07f2e8c5859d2ad0"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.3/tongs-0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5589af165f5216da0385960ef6982c3832a9382e801c1f1d91046d5b48f7c6fe"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
