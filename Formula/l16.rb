class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.72.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.72.0/l16_0.72.0_darwin_arm64.tar.gz"
      sha256 "0021237f23ea8bafe26fe2f09399a811430bce7b6f60a7b09a6865937652fdb3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.72.0/l16_0.72.0_linux_amd64.tar.gz"
      sha256 "0a202958780cfdeb065c0930a7411f11e733aa6c4456c4b79d776f530bea1776"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.72.0/l16_0.72.0_linux_arm64.tar.gz"
      sha256 "01132c25a7782dfab86610e42f980896b24291a171a0bd32b3318e353ff47a70"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
