class Culebra < Formula
  desc "Programming language with a bytecode VM, JIT, and AOT compiler"
  homepage "https://github.com/yhirose/culebra"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yhirose/culebra/releases/download/v0.10.0/culebra-macos-arm64.tar.gz"
      sha256 "e125b4c3f7ca12ea65e8d38bc3187189e0bc23b908a925c47282071916e93a0d"
    else
      odie "culebra: no Intel macOS build is published yet"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/yhirose/culebra/releases/download/v0.10.0/culebra-linux-x64.tar.gz"
      sha256 "6be035ab08ed6769959cf007ccc93bf9a4094bf4f7546539d66cd25eef1e9b1c"
    else
      odie "culebra: no Linux arm64 build is published yet"
    end
  end

  def install
    bin.install "culebra"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/culebra --version")
  end
end
