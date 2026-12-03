class Hakm < Formula
  desc "LLM inference engine in plain C, no llama.cpp or Python"
  homepage "https://github.com/mithraeums/hako"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako.git", branch: "main"

  on_macos do
    url "https://github.com/mithraeums/hako/releases/download/v0.0.11/hakm-macos-universal.tar.gz"
    sha256 "fb4bcc9c0eab8076735116c80ee2d7204c2819c38112bb5396140227f0dcb0a2"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako/releases/download/v0.0.11/hakm-linux-x86_64.tar.gz"
      sha256 "b8fe7785bce853fd69653e18f576036c7b3f053a1b04c7a7c7af61f6411d19dc"
    end
    on_arm do
      url "https://github.com/mithraeums/hako/releases/download/v0.0.11/hakm-linux-arm64.tar.gz"
      sha256 "31ad333255a9dd7009a4f6231e3597859e8ddb1c560575ad2637f69166fe0cde"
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
