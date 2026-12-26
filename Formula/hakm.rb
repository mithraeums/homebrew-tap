class Hakm < Formula
  desc "LLM inference engine in plain C, no llama.cpp or Python"
  homepage "https://github.com/mithraeums/hako"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako.git", branch: "main"

  on_macos do
    url "https://github.com/mithraeums/hako/releases/download/v0.0.19/hakm-macos-universal.tar.gz"
    sha256 "a6e3420f36e754e1650b880495a8dea86c93f49c62e578f873c235f0342ecbde"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako/releases/download/v0.0.19/hakm-linux-x86_64.tar.gz"
      sha256 "987b603e5b04648a5878016d286f63855029d41380e978d0f547430b48e1259e"
    end
    on_arm do
      url "https://github.com/mithraeums/hako/releases/download/v0.0.19/hakm-linux-arm64.tar.gz"
      sha256 "c08717988a30c597020a2e6857d2ddc9c17f2b4ee05e77dceb5e219374effb8e"
    end
  end

  def install
    system "make", "hakm" if build.head?
    bin.install "hakm"
  end

  test do
    assert_match(/hakm v\d/, shell_output("#{bin}/hakm --version"))
  end
end
