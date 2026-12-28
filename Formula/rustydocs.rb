class Rustydocs < Formula
  desc "Find stale documentation sections using Git history"
  homepage "https://github.com/noemaforge/rustydocs"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.11.0/rustydocs_0.11.0_darwin_arm64.tar.gz"
      sha256 "d6a83595812bdc1f0922ce4491a66aa0fdb5fd76c845e9bb31dd70ca34d6ad64"
    end
    on_intel do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.11.0/rustydocs_0.11.0_darwin_amd64.tar.gz"
      sha256 "b198a99ae82414280a1c9e1d5a225553aab14816cd856e8fb127a2eec98338b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.11.0/rustydocs_0.11.0_linux_arm64.tar.gz"
      sha256 "2bb8e5d32ba5c1c614c043c667e79542072e31eb647fef3ba09cf77bffd467c6"
    end
    on_intel do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.11.0/rustydocs_0.11.0_linux_amd64.tar.gz"
      sha256 "633a26cada34b703807018cb4d6fbb491d280f127578d3008f5046da9f4b8272"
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
