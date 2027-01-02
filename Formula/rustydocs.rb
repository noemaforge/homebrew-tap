class Rustydocs < Formula
  desc "Find stale documentation sections using Git history"
  homepage "https://github.com/noemaforge/rustydocs"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.12.0/rustydocs_0.12.0_darwin_arm64.tar.gz"
      sha256 "0dde08aee10f93d790646423935c21fd24849d3137849870a11bb501a2e3bc67"
    end
    on_intel do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.12.0/rustydocs_0.12.0_darwin_amd64.tar.gz"
      sha256 "f6c87c42f456b182e25974dfd5357dcb9eb6f300b6ea4627f6fa1676ebdceadb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.12.0/rustydocs_0.12.0_linux_arm64.tar.gz"
      sha256 "6fadfe9b73f32b61839687567c17d19ac0567ba63336c33669ee0562ff0ab25a"
    end
    on_intel do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.12.0/rustydocs_0.12.0_linux_amd64.tar.gz"
      sha256 "830cb367a4216690a0ebd6f19430135053d5c5d5e67a45b2605c0fd80cd01d96"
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
