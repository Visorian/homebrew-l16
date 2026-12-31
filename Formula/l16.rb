class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.77.2"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.77.2/l16_0.77.2_darwin_arm64.tar.gz"
      sha256 "c75edcf8601f9accd450fe4746ede8c09409a487d2bd43ee5eab7261a8504d92"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.77.2/l16_0.77.2_linux_amd64.tar.gz"
      sha256 "de4dbcb141fd0c9049831bdf69d9426d72c7db57884920aec62411b40f6fada0"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.77.2/l16_0.77.2_linux_arm64.tar.gz"
      sha256 "2ad74126d5d0711df32e5a447bd491a7e32dc394b87b3d573ca6b071b4db02b8"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
