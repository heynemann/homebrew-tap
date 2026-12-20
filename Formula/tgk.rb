class Tgk < Formula
  desc "Test gatekeeper: limit how many test runs of each group execute at once on your machine"
  homepage "https://github.com/heynemann/tgk-rs"
  version "0.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.2/tgk-aarch64-apple-darwin.tar.xz"
      sha256 "7663bbbd5a4f1b714888c0dd83b335d7137d6aa1414c2f64d50b9aa7fc6307e9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.2/tgk-x86_64-apple-darwin.tar.xz"
      sha256 "04bb60b8ed60c8550feb5286ad3695056d23f518edb42b503c5220d42f2c3182"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.2/tgk-aarch64-unknown-linux-musl.tar.xz"
      sha256 "7e047a1709067df69b16fc4b340188c850431cbea28810c7bb35bbdce9d428f8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/heynemann/tgk-rs/releases/download/v0.2.2/tgk-x86_64-unknown-linux-musl.tar.xz"
      sha256 "803e837ad168a944d77762d653feecba03ee69adfc01b867ddc36161dee62077"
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
