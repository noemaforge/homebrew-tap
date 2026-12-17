class Nasca < Formula
  desc "Generate citation-backed OpenAPI 3.1.0 specifications from source code"
  homepage "https://vimanam.dev/nasca/"
  version "0.1.0"
  license "Apache-2.0"

  if OS.mac?
    url "https://static.crates.io/crates/nasca/nasca-0.1.0.crate"
    sha256 "7ca1645a39563d789e185a201b579d584936ec8e9b439b41f7c0c1331f84a013"
    depends_on "rust" => :build
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/noemaforge/nasca/releases/download/v0.1.0/nasca"
      sha256 "e8a21a0d5ac04d70cea0380fc05c9c6fd6c2636a6908787856801ddbe0f6a87f"
    else
      url "https://static.crates.io/crates/nasca/nasca-0.1.0.crate"
      sha256 "7ca1645a39563d789e185a201b579d584936ec8e9b439b41f7c0c1331f84a013"
      depends_on "rust" => :build
    end
  end

  def install
    if File.exist?("Cargo.toml")
      system "cargo", "install", *std_cargo_args
    else
      bin.install "nasca"
    end
  end

  test do
    assert_match "nasca 0.1.0", shell_output("#{bin}/nasca --version")
  end
end
