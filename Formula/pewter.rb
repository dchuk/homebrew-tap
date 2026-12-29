class Pewter < Formula
  desc "Native Apple Silicon Rust + Metal 4.0/3.1 inference engine"
  homepage "https://github.com/dchuk/pewter"
  version "0.5.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/dchuk/pewter/releases/download/v0.5.0/pewter-v0.5.0-aarch64-apple-darwin.tar.gz"
  sha256 "a6423ebbbb493fb7dd56eb31b3ef7766e3523a5935241df41b86903fb5aed357"

  def install
    bin.install "pewter"
  end

  test do
    assert_match "pewter", shell_output("#{bin}/pewter --help")
  end
end
