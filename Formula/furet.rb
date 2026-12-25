class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.5/furet-0.5.5-aarch64-apple-darwin.tar.gz"
      sha256 "8a07469428eb1b4550fdb3a30760d37ab3d2455d41220e7276569181245296ba"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.5/furet-0.5.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ff92dd8314e23e0006732de111327c0963f459f3d768019d82912cbd5d0a0544"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.5/furet-0.5.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b0cca4730de7f803df9a961187a8e06d7917f8d2e3669526183ebb71f25052c8"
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
