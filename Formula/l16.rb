class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.74.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.74.0/l16_0.74.0_darwin_arm64.tar.gz"
      sha256 "56e320e2e0113cbd54371381748b34be1b8a450b43e174096ee26f713178cb37"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.74.0/l16_0.74.0_linux_amd64.tar.gz"
      sha256 "fba8246ef223ba054ec352e6a67d97147b1528543e91c5b5786652d686d1ac84"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.74.0/l16_0.74.0_linux_arm64.tar.gz"
      sha256 "6c96453b3dc331d89ced065f72ca07eca76bba7d55d6b02aad524b8c555b69ec"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
