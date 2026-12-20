class Tgk < Formula
  desc "Test gatekeeper: limit how many test runs of each group execute at once on your machine"
  homepage "https://github.com/heynemann/tgk-rs"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.0/tgk-aarch64-apple-darwin.tar.xz"
      sha256 "6ce408ac6ffa075a402021d07aa07c9cea73dfa5ba9cec5e8770176bfddbb529"
    end
    if Hardware::CPU.intel?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.0/tgk-x86_64-apple-darwin.tar.xz"
      sha256 "d8534a388cf4a53c35bb95d764215ec3ca026e3f2dcdb83441040994dcb90849"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.0/tgk-aarch64-unknown-linux-musl.tar.xz"
      sha256 "d1a1a49c91343f35a133e9ca9822e09922cca5a59e12914c676319b4dea8822b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.0/tgk-x86_64-unknown-linux-musl.tar.xz"
      sha256 "0c2d7eaf261ecf699e2e595f0e745d164610fd9da997e2d80e692bba368a2995"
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
