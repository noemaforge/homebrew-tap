class Nasca < Formula
  desc "Verify source citations, generate OpenAPI 3.1 contracts, and gate cross-language API ports"
  homepage "https://vimanam.dev/nasca"
  version "0.11.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/nasca/releases/download/v0.11.0/nasca-aarch64-apple-darwin.tar.xz"
      sha256 "a9f528da61d51615932870c37e68cc13227927cd34e4e7e36defa345ce18eba8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/nasca/releases/download/v0.11.0/nasca-x86_64-apple-darwin.tar.xz"
      sha256 "03e5b02db37ee6b2db698fbc169933453eead614694989c33206d38869099534"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/nasca/releases/download/v0.11.0/nasca-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3205022bb77f9d6bd412f296bcc3dc44a77a9075b361c41edc85f2f11580b1f4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/nasca/releases/download/v0.11.0/nasca-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8b496ce3ac8a60782a75a488bb46ea06e49634aa5d696ce4d117ba3d40da52e6"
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
