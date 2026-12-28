class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.77.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.77.0/l16_0.77.0_darwin_arm64.tar.gz"
      sha256 "25d4177e81abf8b87b2f21ed7a7f5bc4da71773e159b90d9f82593f97eb265d4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.77.0/l16_0.77.0_linux_amd64.tar.gz"
      sha256 "e718b0befee2c25f6cc7e29e7cd1d19b2ec87b0ddc4bcffa1f1d3e19c3e3fefe"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.77.0/l16_0.77.0_linux_arm64.tar.gz"
      sha256 "f0920adf983a2659617eb9dda41419915498ab1b1887b7beda11b5a0cc020f47"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
