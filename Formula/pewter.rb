class Pewter < Formula
  desc "Native Apple Silicon Rust + Metal 4.0/3.1 inference engine"
  homepage "https://github.com/dchuk/pewter"
  version "0.7.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/dchuk/pewter/releases/download/v0.7.0/pewter-v0.7.0-aarch64-apple-darwin.tar.gz"
  sha256 "9e3d02c1221f6ee82360490629456f322e8fa1d5c70a9dcc002d3f8c650445b1"

  def install
    bin.install "pewter"
  end

  test do
    assert_match "pewter", shell_output("#{bin}/pewter --help")
  end
end
