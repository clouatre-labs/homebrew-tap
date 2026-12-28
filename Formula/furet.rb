class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.6.2/furet-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "cd3f4d9a92c2070066f2ee3ce14927bba87533041a82118d9c7835f14f9766b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.6.2/furet-0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d703b3a47ae8578c0198f08a4b7a09068ed7c440b68abe78509e26f6d8ff8522"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.6.2/furet-0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a20a0a51c189d6dded65cdc1b7c0e7e49abe91dd780730c938e9c6f373d79043"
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
