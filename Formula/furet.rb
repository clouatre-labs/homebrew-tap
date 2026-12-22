class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.1/furet-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "a4f3f707ebe00caabe5423c3dab0661d89aebd7d83a68bdaef7ccf193f4a3718"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.1/furet-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4d1268780a09364982dec43250b2cd3544864cfe2c7745a2f30338df17a3a7d0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.1/furet-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d215ceeff26c7373f21b1dfa4cd2eb67354a2bee469f95cb1456412138980676"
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
