class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.71.1"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.71.1/l16_0.71.1_darwin_arm64.tar.gz"
      sha256 "9f950b1f0bd6cb6c0d27b9c2a13f65537bec1971dbb89afdce3452d93676ed5e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.71.1/l16_0.71.1_linux_amd64.tar.gz"
      sha256 "7279b7a7d6330b5f3fd797bb26e752d4b6e3afcd4ee87e15944c06a9bdef5c98"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.71.1/l16_0.71.1_linux_arm64.tar.gz"
      sha256 "21077b2e54b993fb3c8fa9d8534ec47f9d2270cb3fa57772ef5a477692a1f1d6"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
