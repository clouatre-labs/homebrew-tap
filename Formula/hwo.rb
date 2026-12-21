class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.2.7/hwo-0.2.7-aarch64-apple-darwin.tar.gz"
      sha256 "5ade7793d4d37b2e3b3a57c97fdeaa6dbaf9894f40d262c4d45b208e9289f54a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.2.7/hwo-0.2.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "66a282536d1579a33d74cd5262c9e9284ebb7df8b29498d04104fc4e1710e555"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.2.7/hwo-0.2.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7fd4fc99a7b8f5da4341dfc20f0ba3b919d03186c21e5ad82d2a0d891d031d09"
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
