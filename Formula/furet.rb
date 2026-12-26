class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.7/furet-0.5.7-aarch64-apple-darwin.tar.gz"
      sha256 "429b569bf8255677522682ea1dd46f457ca783eb1758067c4952f48b6e33165d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.7/furet-0.5.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5fdd0fbfc0a00163a472d8ed607d318567aa15d1de17d9c158a29a38578d2b93"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.7/furet-0.5.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7281c9f8641832ef671562aaa20711e99d9277db687e54d1e69d5af8b9791d63"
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
