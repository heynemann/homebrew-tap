class Tgk < Formula
  desc "Test gatekeeper: limit concurrent test runs per group"
  homepage "https://github.com/heynemann/tgk-rs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.4.0/tgk-aarch64-apple-darwin.tar.xz"
      sha256 "95a4eca8328b067839f3a857f198f4b28cab1f3905abff627a2f13ec19eddf32"
    end
    on_intel do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.4.0/tgk-x86_64-apple-darwin.tar.xz"
      sha256 "6e9683e3738b87df1d8b1b93d94a2580bd78a2a30f7996e7eb4cb15b033dc88b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.4.0/tgk-aarch64-unknown-linux-musl.tar.xz"
      sha256 "1a41b5ff4294437b0d33e702d588e67b3defbecadcbb61b4ca050aa8b6a420cd"
    end
    on_intel do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.4.0/tgk-x86_64-unknown-linux-musl.tar.xz"
      sha256 "765fc5be853eeafb39bdc6be38443a363091827ea0bd13ee888c6c968ef425d9"
    end
  end

  def install
    bin.install "tgk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tgk --version")
  end
end
