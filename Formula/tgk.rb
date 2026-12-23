class Tgk < Formula
  desc "Test gatekeeper: limit concurrent test runs per group"
  homepage "https://github.com/heynemann/tgk-rs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.3.2/tgk-aarch64-apple-darwin.tar.xz"
      sha256 "6829134df1219117639134f55b8e0467d41cc95df183d92e9b21dcc954674da7"
    end
    on_intel do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.3.2/tgk-x86_64-apple-darwin.tar.xz"
      sha256 "2141bcae37aaa738e552a4c81b74c33eb40a86d04d1d9ddf1f879e760e1d20dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.3.2/tgk-aarch64-unknown-linux-musl.tar.xz"
      sha256 "6ef981781b9957848ad6c79d169fb2ebb82748ee3a5d0e94c9a76dbe48ca3cc8"
    end
    on_intel do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.3.2/tgk-x86_64-unknown-linux-musl.tar.xz"
      sha256 "e525c2c8e9579cb026940a66dbca26bdf002f36b3ede5c0b0b52c5494e07108c"
    end
  end

  def install
    bin.install "tgk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tgk --version")
  end
end
