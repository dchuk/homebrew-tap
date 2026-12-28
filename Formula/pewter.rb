class Pewter < Formula
  desc "Native Apple Silicon Rust + Metal 4.0/3.1 inference engine"
  homepage "https://github.com/dchuk/pewter"
  version "0.1.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/dchuk/pewter/releases/download/v0.1.0/pewter-v0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "f12c713280a806b4a4826ef45bf4b216c2eeef98e12d0b73014dc6dd742c97c9"

  def install
    bin.install "pewter"
  end

  test do
    assert_match "pewter", shell_output("#{bin}/pewter --help")
  end
end
