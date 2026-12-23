class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.69.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.69.0/l16_0.69.0_darwin_arm64.tar.gz"
      sha256 "1991d91291465f58730808824808c114fc493b6cab9bd562ad4f5488875be0e0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.69.0/l16_0.69.0_linux_amd64.tar.gz"
      sha256 "efcb280121a21becdb78261c0b8796a6458c20a74f608c186d141f6948681143"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.69.0/l16_0.69.0_linux_arm64.tar.gz"
      sha256 "e14f720c7032213b67e2813240316f7b1f47e2ab2dac7fabe4fb82434e518884"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
