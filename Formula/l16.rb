class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.71.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.71.0/l16_0.71.0_darwin_arm64.tar.gz"
      sha256 "7184c2b618261c71c08fb8801c9d51f6f6c37508de3006e2e40b11dc11027599"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.71.0/l16_0.71.0_linux_amd64.tar.gz"
      sha256 "84760a4eece76e45751c505ecb4c4b18d2808cbf42e960c27535f897c1b4039a"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.71.0/l16_0.71.0_linux_arm64.tar.gz"
      sha256 "99714eaddb172c0eb850050c5c6f2b064a9f43f77111b08d03f717c2ba310b05"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
