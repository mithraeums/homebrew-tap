class Hakm < Formula
  desc "LLM inference engine in plain C, no llama.cpp or Python"
  homepage "https://github.com/mithraeums/hako"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako.git", branch: "main"

  on_macos do
    url "https://github.com/mithraeums/hako/releases/download/v0.0.17/hakm-macos-universal.tar.gz"
    sha256 "8d6df0f75e69ae3b65cbfd4c3c21af15a754020b3291e5412fbe384766513106"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako/releases/download/v0.0.17/hakm-linux-x86_64.tar.gz"
      sha256 "04bc1e0766195ff263d5652f02ffc8fd1c1f4fd5aeea2ae44bbfd9a88f34f11f"
    end
    on_arm do
      url "https://github.com/mithraeums/hako/releases/download/v0.0.17/hakm-linux-arm64.tar.gz"
      sha256 "1eac1b4705c097295249c8113b023d09d3a7558a34eba8159696a01971bf147d"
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
