class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.5.1/hwo-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "808732821fd309a651825efe75635bbab8a035e4672b42fc796dbfe0c5633654"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.5.1/hwo-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "788a9d7b0049d3c140aa91d6816d77df2a85de1cef29941adffe47398a7823af"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.5.1/hwo-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab76a0028f8e7502dae6a1923374ac93da9bd247f2beecbab00f71469ede9ad6"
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
