class Pewter < Formula
  desc "Native Apple Silicon Rust + Metal 4.0/3.1 inference engine"
  homepage "https://github.com/dchuk/pewter"
  version "0.9.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/dchuk/pewter/releases/download/v0.9.0/pewter-v0.9.0-aarch64-apple-darwin.tar.gz"
  sha256 "80a663992f1566290d5428e1aa079e1fcf5bac0a65230e550b59bd4d70a12a8b"

  def install
    bin.install "pewter"
  end

  test do
    assert_match "pewter", shell_output("#{bin}/pewter --help")
  end
end
