class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.7.0/furet-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "7525e9695749a20c7491480989f00e6a45a407ab990ea7c9f1e0a7d1cbe00753"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.7.0/furet-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9b0dd34b0ae57d0101d43731cbaaa28e4b484ad8ce0ffbcd966cbd341c053899"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.7.0/furet-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5987d4f4e54c48e238fc04b87d299e61ae3fc24fb40eae4f0f4f6cd3883213dc"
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
