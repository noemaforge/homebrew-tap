class Rustydocs < Formula
  desc "Find stale documentation sections using Git history"
  homepage "https://github.com/noemaforge/rustydocs"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.10.0/rustydocs_0.10.0_darwin_arm64.tar.gz"
      sha256 "7964d310cebbace13364a05cd61d44f1990c4ab9c9891a7e065da4d94e8add7e"
    end
    on_intel do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.10.0/rustydocs_0.10.0_darwin_amd64.tar.gz"
      sha256 "d88656a117355e007e21d2f3bc39ef98ed15a4a43110477cdf54c93a2412d0be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.10.0/rustydocs_0.10.0_linux_arm64.tar.gz"
      sha256 "cf41ff161bf7abdf89ec7355ae4524d3f4d5796d280bf866ee2b4a5b496857b6"
    end
    on_intel do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.10.0/rustydocs_0.10.0_linux_amd64.tar.gz"
      sha256 "ae411f917cbdcd6c4ff3ad2ae09660033d2dfad91ae26f1e65c8aa02b4d7cbb5"
    end
  end

  depends_on "git"

  def install
    bin.install "rustydocs"
  end

  test do
    assert_match "rustydocs v#{version}", shell_output("#{bin}/rustydocs --version")
  end
end
