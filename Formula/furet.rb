class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.4/furet-0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "0e01403bcd4b9654f3587fe755b0db3efd76a0bc88046e9eca933104201286f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.4/furet-0.5.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a5115b0a7430298d4c5c5822454a167c866592fab4516d614542ac6b05ef6c38"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.4/furet-0.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6db31e41c826b6a733b0f588b9cb256065ac5fc653d92ab0e1c7c835f1dbe8cd"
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
