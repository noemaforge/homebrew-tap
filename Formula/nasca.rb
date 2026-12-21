class Nasca < Formula
  desc "Generate citation-backed OpenAPI 3.1.0 specifications from source code"
  homepage "https://vimanam.dev/nasca"
  version "0.5.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/nasca/releases/download/v0.5.1/nasca-aarch64-apple-darwin.tar.xz"
      sha256 "e13e7c120a053a7a2994ceaea5aa7a70fc0c52ee3fe9fc4fdfb524ac58d14013"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/nasca/releases/download/v0.5.1/nasca-x86_64-apple-darwin.tar.xz"
      sha256 "d2d5dfc28647c70798fd392076a7e86bd573ae78863aeec9a574279c5c5588e7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/nasca/releases/download/v0.5.1/nasca-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e1afcee261ab90b559d7b97a5e5c525ca442fe3db5e62201ec52f489a2781755"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/nasca/releases/download/v0.5.1/nasca-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4a7902e68f5d7ace8f9013c5b39391e4536f357931f6675af7675782ac4cd73e"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "nasca"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "nasca"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "nasca"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "nasca"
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
