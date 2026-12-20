class Tgk < Formula
  desc "Test gatekeeper: limit how many test runs of each group execute at once on your machine"
  homepage "https://github.com/heynemann/tgk-rs"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.1/tgk-aarch64-apple-darwin.tar.xz"
      sha256 "0e67ae51f773335c78af440c1948af703629173aea19257f7992c5811dfd619b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.1/tgk-x86_64-apple-darwin.tar.xz"
      sha256 "1506d9cff8d93123517228e4dd942fee47466e99887ab905b91fb5fbe05efab3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.1/tgk-aarch64-unknown-linux-musl.tar.xz"
      sha256 "6848d92c7e91f973eec6df72b27d3b2142efe552c729699ba40ab0a788d4251d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.1/tgk-x86_64-unknown-linux-musl.tar.xz"
      sha256 "58c938e1a6aec416b798265780c03661707c58e74f46952af164aec00cd930c0"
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
