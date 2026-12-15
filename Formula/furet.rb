class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  url "https://github.com/clouatre-labs/furet.sh/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "43061e76856e9b33988e3aecaee0e9fbd78b935681c9b38f300f25008e375d55"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/furet --version")
  end
end
