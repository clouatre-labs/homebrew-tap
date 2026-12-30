class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.9.0/hwo-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "c8136d728b86f36050728c73244fab3a0d515e8543e5096996919bca132b4fa3"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.9.0/hwo-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f0d4746a232727b78483999122038d3b0275ac50b676f460d68b50e1ccd0bdf6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.9.0/hwo-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a1787605fd4649624b0a5efbb6f041c5b46ae3b1ede82980a4dd1631f4b50b06"
    end
  end

  def install
    # Release archives unpack to hwo-<target>/hwo, but Homebrew strips a
    # single top-level archive directory, leaving the binary at the stage
    # root; handle both layouts.
    target = if OS.mac?
      "aarch64-apple-darwin"
    elsif Hardware::CPU.intel?
      "x86_64-unknown-linux-gnu"
    else
      "aarch64-unknown-linux-gnu"
    end
    exe = %W[hwo-#{target}/hwo hwo].find { |p| (buildpath/p).exist? }
    odie "hwo binary not found in the release archive" unless exe
    bin.install exe
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hwo --version")
  end
end
