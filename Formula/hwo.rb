class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.4/hwo-0.3.4-aarch64-apple-darwin.tar.gz"
      sha256 "71c8405448e942466d0a9999fd6ed11bf7a11df9dfb8c088eccaa866419a7651"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.4/hwo-0.3.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "19688b6e27f82856132371e29755497816f0f938b33e7b0fa9afa4d27c5c2168"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.4/hwo-0.3.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f46cebb72b843ba16138311f40e7e048dd9833502cf70a953ae44e342d213436"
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
