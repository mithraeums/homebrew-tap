class Hakm < Formula
  desc "LLM inference engine in plain C, no llama.cpp or Python"
  homepage "https://github.com/mithraeums/hako"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako.git", branch: "main"

  on_macos do
    url "https://github.com/mithraeums/hako/releases/download/v0.0.12/hakm-macos-universal.tar.gz"
    sha256 "d07eb6d76979555a698b5a541f420936aead8d207b1d856d5ceec30a10dc5d6d"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako/releases/download/v0.0.12/hakm-linux-x86_64.tar.gz"
      sha256 "49fc2ec27aced8922af285cc86889e36800031bcfa5ab6938295f836fe3a4926"
    end
    on_arm do
      url "https://github.com/mithraeums/hako/releases/download/v0.0.12/hakm-linux-arm64.tar.gz"
      sha256 "b6811cf9482d756e6c082579b0177d127b7952248498edd4db00cd0f0ea0e3cc"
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
