class Pewter < Formula
  desc "Native Apple Silicon Rust + Metal 4.0/3.1 inference engine"
  homepage "https://github.com/dchuk/pewter"
  version "0.8.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/dchuk/pewter/releases/download/v0.8.0/pewter-v0.8.0-aarch64-apple-darwin.tar.gz"
  sha256 "6faf8f8722b3bbf5a3ad09bba2d1ba200f9b8d35a89d615c5992e5386d76aa8b"

  def install
    bin.install "pewter"
  end

  test do
    assert_match "pewter", shell_output("#{bin}/pewter --help")
  end
end
