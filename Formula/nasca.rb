class Nasca < Formula
  desc "Generate citation-backed OpenAPI 3.1.0 specifications from source code"
  homepage "https://vimanam.dev/nasca"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/nasca/releases/download/v0.3.0/nasca-aarch64-apple-darwin.tar.xz"
      sha256 "a0c1a239f4347eaa6b7bf72bd16185921e6b2e8f7340f70575b3c6254625f65b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/nasca/releases/download/v0.3.0/nasca-x86_64-apple-darwin.tar.xz"
      sha256 "1250fda4e706f350058726b594c9b73da994fea3ddc3681357e8f54cf3f784ff"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/nasca/releases/download/v0.3.0/nasca-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ec5ded61174c455e26e216ff3982faf04c7964dea9f7e34fd1eff250ee53a6e4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/nasca/releases/download/v0.3.0/nasca-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e9201e76ee78517019c2d0564738eb27de29044fd0277038bf43864ae7d75ee6"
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
