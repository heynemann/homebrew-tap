class Tgk < Formula
  desc "Test gatekeeper: limit concurrent test runs per group"
  homepage "https://github.com/heynemann/tgk-rs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.3.1/tgk-aarch64-apple-darwin.tar.xz"
      sha256 "6f09fad92a614886c30bdb295ceba8d8ae1ca7abdcb9d9d368b49b90b00c3857"
    end
    on_intel do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.3.1/tgk-x86_64-apple-darwin.tar.xz"
      sha256 "3b6cbc34bd78f8e1622a1a87cabb5a41f843f6f70bca0b6d97affe7c800e55ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.3.1/tgk-aarch64-unknown-linux-musl.tar.xz"
      sha256 "4759210850a7b1089c3cdd2a9c4105e2fa978ec7d5a4d3a3ac616623c2a40bcc"
    end
    on_intel do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.3.1/tgk-x86_64-unknown-linux-musl.tar.xz"
      sha256 "0f5478442bc26f59256a1221cecdd13d1d2cf6cb9241744cca0acc728fc8228f"
    end
  end

  def install
    bin.install "tgk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tgk --version")
  end
end
