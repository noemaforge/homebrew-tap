class Vimanam < Formula
  desc "Turn OpenAPI, Protocol Buffers, and GraphQL contracts into focused Markdown, agent Skill trees, and breaking-change diffs"
  homepage "https://noemaforge.github.io/vimanam/"
  version "2.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.5.0/vimanam-aarch64-apple-darwin.tar.xz"
      sha256 "6a9b21db2c9706841ef00cedad8e49a27bf46c7988c0ee99b1ff886a856ea0c8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.5.0/vimanam-x86_64-apple-darwin.tar.xz"
      sha256 "f59dbdbf99ff62c4f4a4338adfe2f2152fe9ae139baa9471e5f7c1e668fb0178"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.5.0/vimanam-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "899f1c61c1ad361fbcf9a0bf3fe5b8c8384acd9868538221e859e454f7ecbbb0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.5.0/vimanam-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8159c6982c0860debd4cc4a697b870a0bdda429d39f3ca0db7c1d845fa2a2a2f"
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
