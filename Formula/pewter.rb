class Pewter < Formula
  desc "Native Apple Silicon Rust + Metal 4.0/3.1 + Hybrid ANE inference engine"
  homepage "https://github.com/dchuk/pewter"
  version "0.6.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/dchuk/pewter/releases/download/v0.6.0/pewter-v0.6.0-aarch64-apple-darwin.tar.gz"
  sha256 "2640c6a5c355f902c6f6d2e0f27b500ff7e6440ae98b8f69f266092ba14e37be"

  def install
    bin.install "pewter"
  end

  test do
    assert_match "pewter", shell_output("#{bin}/pewter --help")
  end
end
