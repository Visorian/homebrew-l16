class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.70.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.70.0/l16_0.70.0_darwin_arm64.tar.gz"
      sha256 "7971a6ce98a66d3da39ea1f3e989349321adf6718662d579198a59a1073ca662"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.70.0/l16_0.70.0_linux_amd64.tar.gz"
      sha256 "7d8c365c4e60a2a5a09742faf23006d449af9cb2d1d57f932fea6ea4e99635f2"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.70.0/l16_0.70.0_linux_arm64.tar.gz"
      sha256 "61307821970d61b8053c7789633df30b1906eb4b150434ea76f3771549bfd054"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
