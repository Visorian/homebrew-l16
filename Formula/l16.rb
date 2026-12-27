class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.76.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.76.0/l16_0.76.0_darwin_arm64.tar.gz"
      sha256 "595e31a41fbfdcd06dfb9a13ed686d2c9890a9301967e4ec437929a45ec83ff2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.76.0/l16_0.76.0_linux_amd64.tar.gz"
      sha256 "6fa4fd61999ef36e48fb8c12216336d8bbf82e772df52ea2a2d0eb90129c7fa3"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.76.0/l16_0.76.0_linux_arm64.tar.gz"
      sha256 "a707958244f5e3cb0fa06d8bcd772a9f72c741ff6c2b3ff55c5aeb47d12d4c6a"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
