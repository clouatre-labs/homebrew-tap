class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.7.0/hwo-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "07b635fab4bb681508f49026445b09767bb3eade99c1a9f38c237ff5707a6469"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.7.0/hwo-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "596dfe2414a8cd5ddd75364c4ab35e7f123468b2f857ef8a3acce96d7883e7ba"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.7.0/hwo-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b0676bb6df612fe684048de0230de131fe8da0f48dbaf6148dbcb8550f849f13"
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
