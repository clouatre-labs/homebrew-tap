class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  url "https://github.com/clouatre-labs/furet.sh/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "823b58d875f4c456dcdaf5d2c7fe97349cfce16a29755452d490ef0df15442c4"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/furet --version")
  end
end
