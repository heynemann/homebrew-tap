class Tgk < Formula
  desc "Test gatekeeper: limit concurrent test runs per group"
  homepage "https://github.com/heynemann/tgk-rs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.5.1/tgk-aarch64-apple-darwin.tar.xz"
      sha256 "595f5c1768c82e09947c04c5b9fcee3bcd26799b5d8078bc8c1768a5e16dfd24"
    end
    on_intel do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.5.1/tgk-x86_64-apple-darwin.tar.xz"
      sha256 "8db00072003057ca213f39ce5f0a2cd16f0e1e954e001f062776cee34377a01f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.5.1/tgk-aarch64-unknown-linux-musl.tar.xz"
      sha256 "dd57b1c85956f404a4450cdbb43c59f1cadbd74e33ab6cfdad1f5adb5f7576f2"
    end
    on_intel do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.5.1/tgk-x86_64-unknown-linux-musl.tar.xz"
      sha256 "149b81743c476f0e62cdd7abefa5ed035721b04ed0929b09456a81041ea1c7e8"
    end
  end

  def install
    bin.install "tgk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tgk --version")
  end
end
