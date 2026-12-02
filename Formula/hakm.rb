class Hakm < Formula
  desc "LLM inference engine in plain C, no llama.cpp or Python"
  homepage "https://github.com/mithraeums/hako"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako.git", branch: "main"

  on_macos do
    url "https://github.com/mithraeums/hako/releases/download/v0.0.9/hakm-macos-universal.tar.gz"
    sha256 "b0b78e86d9779f7431ed36a927e7c76cb8698a7e77ae5f9fc657c316ee7a2fc1"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako/releases/download/v0.0.9/hakm-linux-x86_64.tar.gz"
      sha256 "e1e5c91f12db57589429e02c9e47e78d1b783db7e4182a2af0c8b276245a173c"
    end
    on_arm do
      url "https://github.com/mithraeums/hako/releases/download/v0.0.9/hakm-linux-arm64.tar.gz"
      sha256 "a82898860d385aa283e911bd39fdad21e6106fe999d3fa50b7f3d4365a3e2882"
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
