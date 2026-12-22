class Nasca < Formula
  desc "Generate citation-backed OpenAPI 3.1.0 specifications from source code"
  homepage "https://vimanam.dev/nasca"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/nasca/releases/download/v0.6.0/nasca-aarch64-apple-darwin.tar.xz"
      sha256 "a1bd68a2d405e248a5e7f9705e5487ae3ac561ac3dd85ca833c31e8eaedd4405"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/nasca/releases/download/v0.6.0/nasca-x86_64-apple-darwin.tar.xz"
      sha256 "723bbf87a40f4699a4068fa920877a9d4afddabe2d7ecd619d220487de902723"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/nasca/releases/download/v0.6.0/nasca-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5a889a1298f4b3125eb803db930f68e13654d28b8855933a7df1cb6ecdb0fdb4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/nasca/releases/download/v0.6.0/nasca-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8347b1147b2a5fe7d2c5e635effdee6c3ab8e6096e91ca9fca1d3fe55e55947f"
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
