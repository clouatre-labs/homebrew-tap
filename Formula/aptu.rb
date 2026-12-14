class Aptu < Formula
  desc "Gamified OSS issue triage with AI assistance"
  homepage "https://github.com/clouatre-labs/aptu"
  license "Apache-2.0"
  deprecate! date: "2026-12-13", because: :repo_archived
  
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/clouatre-labs/aptu/releases/download/v0.14.4/aptu-cli-0.14.4-aarch64-apple-darwin.tar.gz"
    sha256 "c5aeb363a7e7926e98078164efbbac13430ccb3b78ff91c00002234f0e7d652c"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/clouatre-labs/aptu/releases/download/v0.14.4/aptu-cli-0.14.4-aarch64-unknown-linux-musl.tar.gz"
    sha256 "f8199c50cd0c4203f5d0b1cf1089c72d37bf321439f088dddcf3ef2ba0372b70"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/clouatre-labs/aptu/releases/download/v0.14.4/aptu-cli-0.14.4-x86_64-unknown-linux-musl.tar.gz"
    sha256 "679e72943834af41dcdb2066e508e82a5c40940ef4dc100364017a2548f77c4a"
  end
  
  def install
    bin.install "aptu"
  end
  
  test do
    assert_match version.to_s, shell_output("#{bin}/aptu --version")
  end
end
