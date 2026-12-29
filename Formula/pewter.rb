class Pewter < Formula
  desc "Native Apple Silicon Rust + Metal 4.0/3.1 inference engine"
  homepage "https://github.com/dchuk/pewter"
  version "0.4.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/dchuk/pewter/releases/download/v0.4.0/pewter-v0.4.0-aarch64-apple-darwin.tar.gz"
  sha256 "83cccb28524cc79bfb63975f2dfb492bc164ece5e234f3a7ad3510b28a030aec"

  def install
    bin.install "pewter"
  end

  test do
    assert_match "pewter", shell_output("#{bin}/pewter --help")
  end
end
