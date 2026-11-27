class Vimanam < Formula
  desc "Turn OpenAPI, Protocol Buffers, and GraphQL contracts into focused Markdown, agent Skill trees, and breaking-change diffs"
  homepage "https://noemaforge.github.io/vimanam/"
  version "2.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.3.0/vimanam-aarch64-apple-darwin.tar.xz"
      sha256 "fda8b5d77c0f6f35b37cc543a72c3e9e7dd3f20b540d50fc5f700567126fc8b7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.3.0/vimanam-x86_64-apple-darwin.tar.xz"
      sha256 "88fff3210b34409ec268918c1fd2dc1955df6956a904558a263c62f3ddd8c8c4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.3.0/vimanam-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d4e9c8c14a058fcecdfedd544ef37d4a2ea6b844b298543b59684cbc31f11a03"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/vimanam/releases/download/v2.3.0/vimanam-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5f5d6c6561054367258a476a32096740c952907e91b9bd54c39facf57604ab12"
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
