class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.2/furet-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "d70e72983c77f3e78fd616af7b491d897917e0812bd45b51cdb08340afa6bbaf"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.2/furet-0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3dab0af672ba9a8787b20d68adb51293bf294306d63da7a719f30cd371283a12"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.2/furet-0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fbd413e044a2a644fcbfaf342febe2bff3c9392851e867503d6e39d8e1290f5a"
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
