class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.6/hwo-0.3.6-aarch64-apple-darwin.tar.gz"
      sha256 "3126d209a0a79daa74653f76241de9a1e6eb995b017f9cc74afc2264b2d96c41"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.6/hwo-0.3.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a947d075b2329fc8b3f5798bea0e701f7d68f9195507dadf7b7adf445644b7c6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.6/hwo-0.3.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "18fd3df3820aa6f7811a915270826c2a4422d8c7000112830ef7c697759dd674"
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
