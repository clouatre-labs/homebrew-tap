class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.5.2/hwo-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "ed8cb6f3cb66e298980498d87b7e53f57f85083c5d98ac0cd193e72c76912871"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.5.2/hwo-0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "133c2eacee257ba6f6ebf6415322982dc2bdb640cf212bb77d13c9e33c656abd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.5.2/hwo-0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc84e924f289dac1463c538713158ac995480d0c4e1de8b6b0230c16a37e69b9"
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
