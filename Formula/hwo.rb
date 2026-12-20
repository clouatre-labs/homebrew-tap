class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.2.3/hwo-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "5489e9cf8a62c5680e50775d7bd9c72d7ff9483448138edb9d5bf063c84b2062"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.2.3/hwo-0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0a5bf3a70b524833f1af0ec73008743cf372d87b04864bb366dd21062357c53a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.2.3/hwo-0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be7d9d06512275d53bf804d46323fdd4485f29eb70a02c1ec0c529664651661c"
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
