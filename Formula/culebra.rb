class Culebra < Formula
  desc "Programming language with a bytecode VM, JIT, and AOT compiler"
  homepage "https://github.com/yhirose/culebra"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yhirose/culebra/releases/download/v0.9.0/culebra-macos-arm64.tar.gz"
      sha256 "a9dab5735c9b4b3c8cad958ae9a538e9a12678ef93bf32a8b5199ab6a432cf7f"
    else
      odie "culebra: no Intel macOS build is published yet"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/yhirose/culebra/releases/download/v0.9.0/culebra-linux-x64.tar.gz"
      sha256 "e0fd645433ac41aaab1a8d82a496ef2d6fcb0f7a80ce49b5a160304d6ec980a1"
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
