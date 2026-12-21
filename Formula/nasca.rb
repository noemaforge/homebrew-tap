class Nasca < Formula
  desc "Generate citation-backed OpenAPI 3.1.0 specifications from source code"
  homepage "https://vimanam.dev/nasca"
  version "0.5.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/nasca/releases/download/v0.5.2/nasca-aarch64-apple-darwin.tar.xz"
      sha256 "44a52bdad66976044b4944f9b8f045619ea6db10493b192d0ab1bac896fc6403"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/nasca/releases/download/v0.5.2/nasca-x86_64-apple-darwin.tar.xz"
      sha256 "93afbb7bb507231a68239d341eb46390b23aeaaad548c8976e54d1bf398402cf"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/nasca/releases/download/v0.5.2/nasca-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f47c19f9164e20d26d9f7f619a3dea1d07eff0bd6aa4e12eedc3a18faaf3fa95"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/nasca/releases/download/v0.5.2/nasca-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a68a0912bc9592a1dba7ef89f318b49ba9fc716cb9263aff32641d2c5b297c12"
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
