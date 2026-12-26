class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.6/furet-0.5.6-aarch64-apple-darwin.tar.gz"
      sha256 "d7d0c2f299103b5fb19255886a5675dee598ac4c11b3da004bdd46a726ffc951"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.6/furet-0.5.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "42712627b5c691c6815cb8a02fac600b0d14a4546430877b18266c14e406b971"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.6/furet-0.5.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c0a34d79bc43e0ba1d26d286a15382abb0d13fdee3b0d7e2fd459e531ef7664c"
    end
  end

  def install
    # Release archives unpack to furet-<target>/furet, but Homebrew strips a
    # single top-level archive directory, leaving the binary at the stage
    # root; handle both layouts.
    target = if OS.mac?
      "aarch64-apple-darwin"
    elsif Hardware::CPU.intel?
      "x86_64-unknown-linux-gnu"
    else
      "aarch64-unknown-linux-gnu"
    end
    exe = %W[furet-#{target}/furet furet].find { |p| (buildpath/p).exist? }
    odie "furet binary not found in the release archive" unless exe
    bin.install exe
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/furet --version")
  end
end
