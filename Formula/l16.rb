class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.73.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.73.0/l16_0.73.0_darwin_arm64.tar.gz"
      sha256 "7e6689d9f3fd18bc4b375580ef20c40573633d2b40ed261869220deeed17ef15"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.73.0/l16_0.73.0_linux_amd64.tar.gz"
      sha256 "0ecccd0ebd38a4b2fa419af690b00e9965c972637e9ddf4dbbd328436991a52f"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.73.0/l16_0.73.0_linux_arm64.tar.gz"
      sha256 "33e866c43f9f864adcfc31ed67624c88b2b4a8bf29bd94913196e31080aa2cf7"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
