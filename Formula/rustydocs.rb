class Rustydocs < Formula
  desc "Find stale documentation sections using Git history"
  homepage "https://github.com/noemaforge/rustydocs"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.9.0/rustydocs_0.9.0_darwin_arm64.tar.gz"
      sha256 "ca5f6d176638ef400afedffd5fa5ed7f324f15fed5f215d99bf33bd741f0ff87"
    end
    on_intel do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.9.0/rustydocs_0.9.0_darwin_amd64.tar.gz"
      sha256 "888c967dd53e3eef8c129f2de43eb22ee933413b5a4170de2e2de08184be2a6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.9.0/rustydocs_0.9.0_linux_arm64.tar.gz"
      sha256 "abf5bbb70d25a54a50ff3d7934281c1e02e14a3cd5f81e131bf15eca00b69d2b"
    end
    on_intel do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.9.0/rustydocs_0.9.0_linux_amd64.tar.gz"
      sha256 "0710b6749c6e4e17a4427cb605bbe03483074b5382d0300100f52e8985e595e8"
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
