class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.71.2"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.71.2/l16_0.71.2_darwin_arm64.tar.gz"
      sha256 "eeed27b1a8c87922000fc5e26a6bdfd1ea81b29b22a7c3a35b68fdd1ccf79b47"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.71.2/l16_0.71.2_linux_amd64.tar.gz"
      sha256 "9824d3a3a19e8b86c2f2a7452f75cba13110c2b6ce4077abca0ae6ed64195ab2"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.71.2/l16_0.71.2_linux_arm64.tar.gz"
      sha256 "11641951bf49f59fae4dd5febc67f1f1f8ba3d6ef79a4921fc27ca854ac776cd"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
