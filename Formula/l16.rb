class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.67.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.67.0/l16_0.67.0_darwin_arm64.tar.gz"
      sha256 "625e0740c6959fb514785f2da777d450802a991ce98aad6321a703ad018fcd8a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.67.0/l16_0.67.0_linux_amd64.tar.gz"
      sha256 "3759ad8824a745ae93b5f57ee5191ab7b6e55f60c0eec045afdd577c892178f2"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.67.0/l16_0.67.0_linux_arm64.tar.gz"
      sha256 "27d9523529be0c124be614aa500b40719eeff8c0b2e9b5d04026816fbdc6902b"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
