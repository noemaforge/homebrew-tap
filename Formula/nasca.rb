class Nasca < Formula
  desc "Generate citation-backed OpenAPI 3.1.0 specifications from source code"
  homepage "https://vimanam.dev/nasca"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/nasca/releases/download/v0.7.0/nasca-aarch64-apple-darwin.tar.xz"
      sha256 "fdf65594873247ccb3282e9bfafda407259a4a7fb862480c287f2b738d843856"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/nasca/releases/download/v0.7.0/nasca-x86_64-apple-darwin.tar.xz"
      sha256 "b4631c225353d3b0b5b2d6c686b4a59e2dbb8d7800d2ebc2e234d5097835e0d3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/nasca/releases/download/v0.7.0/nasca-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d9051c7f5b97e3c4edd4b5d414a2cc10e7ccd053254d44d4347d475916c52f5b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/nasca/releases/download/v0.7.0/nasca-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "75d305fd81ce2118e81f51c6f78175ac74bcc432e8101f7251352634a692cfd2"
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
