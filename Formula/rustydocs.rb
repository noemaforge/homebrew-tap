class Rustydocs < Formula
  desc "Find stale documentation sections using Git history"
  homepage "https://github.com/noemaforge/rustydocs"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.8.0/rustydocs_0.8.0_darwin_arm64.tar.gz"
      sha256 "6747ddc5c631c90581d8fbc51be6de1b082861d9f73b990cc22781831206d36c"
    end
    on_intel do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.8.0/rustydocs_0.8.0_darwin_amd64.tar.gz"
      sha256 "d210f44718c13339672e368d3cb588ec80ad59032a71309511d5b24a92d41356"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.8.0/rustydocs_0.8.0_linux_arm64.tar.gz"
      sha256 "6004adadbeeeef3adf6ad19f1af864425a8958594d9b8c912a8181e14f3ff0ea"
    end
    on_intel do
      url "https://github.com/noemaforge/rustydocs/releases/download/v0.8.0/rustydocs_0.8.0_linux_amd64.tar.gz"
      sha256 "310e5f6c5916c35c59ca9df2551deffacf51c122b91205e042b71ccb46812954"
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
