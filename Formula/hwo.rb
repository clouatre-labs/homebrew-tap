class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.9.1/hwo-0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "efef80b471e5bf8d6b89b8c88e692b262ede71400b0c4b6e61108c1bb7a4cd17"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.9.1/hwo-0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3846dfa635bc5ba99f43c6fb05b9f55a4d2879d31b08395722bf3d34b91bf1e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.9.1/hwo-0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a427f5a8f2d70322a2461701b8957ef1d1d5c8ad44227820bfd79e329cef6c30"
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
