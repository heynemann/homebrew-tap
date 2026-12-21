class Tgk < Formula
  desc "Test gatekeeper: limit concurrent test runs per group"
  homepage "https://github.com/heynemann/tgk-rs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.3/tgk-aarch64-apple-darwin.tar.xz"
      sha256 "b44ee189f248415b9f86faa734f4b7c2dfa2548c91f65d6fddde9a422a30d822"
    end
    on_intel do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.3/tgk-x86_64-apple-darwin.tar.xz"
      sha256 "818d21fdc438f55faffc742cc38e8bc29ff640704b30dc07211c2cb4394b5a28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.3/tgk-aarch64-unknown-linux-musl.tar.xz"
      sha256 "6ad420af6cb9bc596f404e472fe6f1627344baf7c28aa25d976226959443204a"
    end
    on_intel do
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.3/tgk-x86_64-unknown-linux-musl.tar.xz"
      sha256 "898eb577026e1f077b26a26f682eb71575a7580266f1a3516218cacb0604d47a"
    end
  end

  def install
    bin.install "tgk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tgk --version")
  end
end
