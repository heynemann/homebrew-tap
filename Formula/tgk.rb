class Tgk < Formula
  desc "Test gatekeeper: limit how many test runs of each group execute at once on your machine"
  homepage "https://github.com/heynemann/tgk-rs"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.1.0/tgk-aarch64-apple-darwin.tar.xz"
      sha256 "58f25e60442a949b67e79aff277d0bd36cf9a3afc0364fa04bc8215abdccd790"
    end
    if Hardware::CPU.intel?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.1.0/tgk-x86_64-apple-darwin.tar.xz"
      sha256 "8414334add9ba7866bff5ca61ed9cda9fdeb4c8ceafbafa14600af92ff9f7912"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.1.0/tgk-aarch64-unknown-linux-musl.tar.xz"
      sha256 "c0408bf0469543f9ec1528523a7b088e4bc1d6ab2ed9d3d00c8512d9ce3ef3fb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.1.0/tgk-x86_64-unknown-linux-musl.tar.xz"
      sha256 "134987242eb4d754695fa925a4ed80f71a501147caf14c1fdd9908c34d9b77a4"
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
