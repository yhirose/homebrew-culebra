class Culebra < Formula
  desc "Programming language with a bytecode VM, JIT, and AOT compiler"
  homepage "https://github.com/yhirose/culebra"
  version "0.10.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yhirose/culebra/releases/download/v0.10.1/culebra-macos-arm64.tar.gz"
      sha256 "a1043dfb43236c249d014230fadb4738b8696a0260acc45ec648cea1fed7f3f2"
    else
      odie "culebra: no Intel macOS build is published yet"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/yhirose/culebra/releases/download/v0.10.1/culebra-linux-x64.tar.gz"
      sha256 "88de5d619699ede901043a07463b1121087435b9d604208e9af6b032953618fe"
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
