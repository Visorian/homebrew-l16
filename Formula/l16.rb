class L16 < Formula
  desc "Run applications locally with hot reload and inspect Link16"
  homepage "https://link16.com/docs/l16-cli"
  version "0.75.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.75.0/l16_0.75.0_darwin_arm64.tar.gz"
      sha256 "4f98b96e8c8b2e58936b771af21ce995f17c7b2156c76ba46e5c6ffb655c15c3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.75.0/l16_0.75.0_linux_amd64.tar.gz"
      sha256 "3660af02bb39a8532e3c39f0dbdda03206b16e7dae3edaea6919af9d1ac773c9"
    end
    on_arm do
      url "https://github.com/Visorian/homebrew-l16/releases/download/v0.75.0/l16_0.75.0_linux_arm64.tar.gz"
      sha256 "eb7c37184fa33c21a3badffb8bcc99681fd490a53c1f5b363ea726a68c5cb318"
    end
  end

  def install
    bin.install "l16"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/l16 version").strip
  end
end
