class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.78.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.78.0/l16_0.78.0_darwin_arm64.tar.gz"
      sha256 "f14b10ffa6d495ed403a00116c9122e10d60796175808f36ccade84510bdb73c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.78.0/l16_0.78.0_linux_amd64.tar.gz"
      sha256 "40d5ff6b0cf267a49fe1050bedb85afaa64bc7b38927af5a0b381817e8e2abb6"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.78.0/l16_0.78.0_linux_arm64.tar.gz"
      sha256 "7adac4f7fd9b444651bad533029a75a71437c3329ff0051d80cb824c15ac71b7"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
