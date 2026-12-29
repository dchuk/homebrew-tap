class Pewter < Formula
  desc "Native Apple Silicon Rust + Metal 4.0/3.1 inference engine"
  homepage "https://github.com/dchuk/pewter"
  version "0.3.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/dchuk/pewter/releases/download/v0.3.0/pewter-v0.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "6fb8aa1fb8df2e72f9012962f4d4949acca1d0dd41d719a3b119922c2c7e734f"

  def install
    bin.install "pewter"
  end

  test do
    assert_match "pewter", shell_output("#{bin}/pewter --help")
  end
end
