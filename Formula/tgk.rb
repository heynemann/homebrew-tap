class Tgk < Formula
  desc "Test gatekeeper: limit how many test runs of each group execute at once on your machine"
  homepage "https://github.com/heynemann/tgk-rs"
  version "0.2.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.3/tgk-aarch64-apple-darwin.tar.xz"
      sha256 "b44ee189f248415b9f86faa734f4b7c2dfa2548c91f65d6fddde9a422a30d822"
    end
    if Hardware::CPU.intel?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.3/tgk-x86_64-apple-darwin.tar.xz"
      sha256 "818d21fdc438f55faffc742cc38e8bc29ff640704b30dc07211c2cb4394b5a28"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.3/tgk-aarch64-unknown-linux-musl.tar.xz"
      sha256 "6ad420af6cb9bc596f404e472fe6f1627344baf7c28aa25d976226959443204a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.3/tgk-x86_64-unknown-linux-musl.tar.xz"
      sha256 "898eb577026e1f077b26a26f682eb71575a7580266f1a3516218cacb0604d47a"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "tgk"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "tgk"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "tgk"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "tgk"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
