class Vimanam < Formula
  desc "Turn OpenAPI, Protocol Buffers, and GraphQL contracts into focused Markdown, agent Skill trees, and breaking-change diffs"
  homepage "https://vimanam.dev/"
  version "2.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.6.0/vimanam-aarch64-apple-darwin.tar.xz"
      sha256 "e4687c5da5add376492f753a62fad71cf662a97feb78231ba743fbd86462a815"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.6.0/vimanam-x86_64-apple-darwin.tar.xz"
      sha256 "a82079deab00c36854d809f071090f2101ab4672b6ad9ea8f03c415014c889fc"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.6.0/vimanam-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e66a09148a2229621c55d9454a18af91ebda36add1857aacc475e65252558656"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.6.0/vimanam-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b64616426c60ab9ceeaa95d24293c863e60ce31615d64fa4dd2148b318ca3f73"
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
      bin.install "vimanam"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "vimanam"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "vimanam"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "vimanam"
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
