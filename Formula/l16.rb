class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.77.1"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.77.1/l16_0.77.1_darwin_arm64.tar.gz"
      sha256 "1f659f571ca2559b94304182cc17b6f2aa9b4de7f0c636f77dc80d6bb97332c7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.77.1/l16_0.77.1_linux_amd64.tar.gz"
      sha256 "9adc86aa0b6d10f865d2847ee24b1850a948c05049e88160250f2d3080c82f67"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.77.1/l16_0.77.1_linux_arm64.tar.gz"
      sha256 "27aaf2a27f938a2b29ab5e04781849a3b755a50787f72dace9b4f23162bffe85"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
