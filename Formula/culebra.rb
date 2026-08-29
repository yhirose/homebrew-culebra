class Culebra < Formula
  desc "Programming language with a bytecode VM, JIT, and AOT compiler"
  homepage "https://github.com/yhirose/culebra"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yhirose/culebra/releases/download/v0.4.0/culebra-macos-arm64.tar.gz"
      sha256 "e0765a2fb71cc7a9eb71a43e2473e78488c81b323c0e522a4b6d15712e559a17"
    else
      odie "culebra: no Intel macOS build is published yet"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/yhirose/culebra/releases/download/v0.4.0/culebra-linux-x64.tar.gz"
      sha256 "6a8235e630a09fde0cc82fa3f099660c96810f61d31b1897a5d56a79baf35db6"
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
