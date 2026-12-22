class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.1/hwo-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "dcdb43142d8c1e0d0594cadfcee321f558e3628c337cc495585aa2f587530826"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.1/hwo-0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "abe41fd93afe2331a896402346a5905d1ebb4d8bf50814bbdec513976544291b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.1/hwo-0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c11a6898b9fb77f2f170f2a04ed813b888e6b362f53270e38c1b86d59ff577be"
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
