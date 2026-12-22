class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.2/hwo-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "8c69144cb4451c2331c10fab93f2de64b9c985bb385fc09450d331f889fec26c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.2/hwo-0.3.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "78119ff57c848576331feda06a4c65ec6edee6690a57736ced30e23f3b5d7eea"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.2/hwo-0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e5a6cc42fbf85affab5d12fce35bc26bae18414f92905b57d943a67d31eb4e54"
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
