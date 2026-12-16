class Vimanam < Formula
  desc "Turn OpenAPI, Protocol Buffers, and GraphQL contracts into focused Markdown, agent Skill trees, and breaking-change diffs"
  homepage "https://vimanam.dev/"
  version "2.7.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.7.1/vimanam-aarch64-apple-darwin.tar.xz"
      sha256 "0e68b22d0e2d6e83c9ccca62f864ee93961d375731c6e41d189fe02e8cbdeecd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.7.1/vimanam-x86_64-apple-darwin.tar.xz"
      sha256 "3f1a85bc5cc1de32cf1172e889d1c9a1ac4a1e9423eadbc669441278135a52cf"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.7.1/vimanam-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "842d523c19b4e1aee7a9e1deb94ca278c1550374e067c76b6d3ae0e75723282f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.7.1/vimanam-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c66ac4c5760b7b2276c7af378ce350350a1ba5b5f96210b9eb01839fd27ae216"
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
