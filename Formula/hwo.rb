class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.0/hwo-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "e875f74e3778b43ae68cac7c96aa44aebbe12c8bf6d6e9aaaec7db774f24a2ea"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.0/hwo-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "68d4442789b4f84a1c8de1e9edfb43cb03d09fda4f186a6babe214117743923d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.0/hwo-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "44bd44c681a57a0cfb6210e215f4368eb671f46afd12463226850fe010fde3b8"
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
