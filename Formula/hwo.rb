class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.1.2/hwo-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "25ace6200a6131c5703ad64454296a188bea51947d5ceb67ed4cee2fde9e29b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.1.2/hwo-0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d6f178569413d8da87663716b363de0221f3fdf4cbc5d8dcecd6c09ca91325f9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.1.2/hwo-0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7c886b4ebe26746a9146f6a5dd35000c12907c998ac8623f27263d4c11490e9c"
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
