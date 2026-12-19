class Rustydocs < Formula
  desc "Find stale documentation sections using Git history"
  homepage "https://github.com/noemaforge/rustydocs"
  version "0.9.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.9.1/rustydocs_0.9.1_darwin_arm64.tar.gz"
      sha256 "30621e2c346ec592759f651cabce1bc5cedd73c58caf45f07f36bb9045774399"
    end
    on_intel do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.9.1/rustydocs_0.9.1_darwin_amd64.tar.gz"
      sha256 "fc2ec1895f24c7770b7ab764b7f499fcbc71058f5d709124a415fbff5f768a3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.9.1/rustydocs_0.9.1_linux_arm64.tar.gz"
      sha256 "1108ddb05ffed43b81db15db39a15e41d961589ca923c7cb0981dd0ff141d386"
    end
    on_intel do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.9.1/rustydocs_0.9.1_linux_amd64.tar.gz"
      sha256 "120978562a5fc58ec576983ace07295c08932d274a10b9bbef1458fb93fab1cd"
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
