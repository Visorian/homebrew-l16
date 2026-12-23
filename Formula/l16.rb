class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.68.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.68.0/l16_0.68.0_darwin_arm64.tar.gz"
      sha256 "1e759e36660e8faede1a5570f35a2535b0a71f25166318b39bed6ac0328e702b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.68.0/l16_0.68.0_linux_amd64.tar.gz"
      sha256 "e7596fa6af7989c9f7c1b27cf3670c3a92888fdaf395f172d4bb059d84d9c660"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.68.0/l16_0.68.0_linux_arm64.tar.gz"
      sha256 "5b0a9584a3b5a59b30f0fe973ec2c61f7bbbf02a37fa0c23c64e640abf2603e2"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
