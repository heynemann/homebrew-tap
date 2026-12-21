class Tgk < Formula
  desc "Test gatekeeper: limit concurrent test runs per group"
  homepage "https://github.com/heynemann/tgk-rs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.3.0/tgk-aarch64-apple-darwin.tar.xz"
      sha256 "c9705110107b6006f926c1d870c74b0d97a14c09368c6bdd1d284364c25e2912"
    end
    on_intel do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.3.0/tgk-x86_64-apple-darwin.tar.xz"
      sha256 "9ea294dd5db4184c0ad55d1dad2f5e4bcdb07b014184493d5d6f77524dd25431"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.3.0/tgk-aarch64-unknown-linux-musl.tar.xz"
      sha256 "1b2c906ee5c1fe6f603e9b74a6a7d5c9f3afbea148fb4fc1d4295f2c3e910eb9"
    end
    on_intel do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.3.0/tgk-x86_64-unknown-linux-musl.tar.xz"
      sha256 "5d4220b6286811d633878f0a1b99d3a7cabe2ac47e94037ef7159f3de9a853c1"
    end
  end

  def install
    bin.install "tgk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tgk --version")
  end
end
