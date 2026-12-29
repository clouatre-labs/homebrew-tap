class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.8.0/furet-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "80bef0a1bb3646b256d92f4163ee3efa9e52725e76536f54f485c324a9bbfb02"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.8.0/furet-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "116af12f052a60aad652d05fbb949d701824f8b0f144b291577ed60c57e1eb87"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.8.0/furet-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf9188de196cad954bbd1f8d355af0b82808bf667897023758e66b83351eea3d"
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
