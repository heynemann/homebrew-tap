class Tgk < Formula
  desc "Test gatekeeper: limit concurrent test runs per group"
  homepage "https://github.com/heynemann/tgk-rs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.5.0/tgk-aarch64-apple-darwin.tar.xz"
      sha256 "39856aa29885699ecb459c00b901487527b1131e3bbd7db3a73c519d1cbe140d"
    end
    on_intel do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.5.0/tgk-x86_64-apple-darwin.tar.xz"
      sha256 "2311830c78482cc3e2863f884ef990ccf8e3f11c90d9d00721bd643293d665f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.5.0/tgk-aarch64-unknown-linux-musl.tar.xz"
      sha256 "a125784a1150c8c410275ce87e6f734b9a5aa88db7107d9949c404b87c8c5034"
    end
    on_intel do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.5.0/tgk-x86_64-unknown-linux-musl.tar.xz"
      sha256 "2569866936eb8b01ae1a00ab31f39a05db866e14aac3dce6317c0e1e643c75e2"
    end
  end

  def install
    bin.install "tgk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tgk --version")
  end
end
