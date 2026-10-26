class Culebra < Formula
  desc "Programming language with a bytecode VM, JIT, and AOT compiler"
  homepage "https://github.com/yhirose/culebra"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yhirose/culebra/releases/download/v0.8.0/culebra-macos-arm64.tar.gz"
      sha256 "9456ca794ee6077f5ba145e9b702ef7de525abe57e6bd4132fa6fc67ca37ec65"
    else
      odie "culebra: no Intel macOS build is published yet"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/yhirose/culebra/releases/download/v0.8.0/culebra-linux-x64.tar.gz"
      sha256 "9ed6b687b8d89950ea14d2d1c50e8d593d52542f4b552ffb927ab89759d746db"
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
