class Hakm < Formula
  desc "LLM inference engine in plain C, no llama.cpp or Python"
  homepage "https://github.com/mithraeums/hako"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako.git", branch: "main"

  on_macos do
    url "https://github.com/mithraeums/hako/releases/download/v0.0.15/hakm-macos-universal.tar.gz"
    sha256 "c79faa1fb87741fa8f9a8f83194cbb0e1725cf50468f65fc70e962a080d1c8ce"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako/releases/download/v0.0.15/hakm-linux-x86_64.tar.gz"
      sha256 "a67a228d40e71875a1d7a8b6882186588bbf22442f19f411cf3fdb3843e99565"
    end
    on_arm do
      url "https://github.com/mithraeums/hako/releases/download/v0.0.15/hakm-linux-arm64.tar.gz"
      sha256 "fe06cfea3989ce3abb6686cfc21407a31efde383bfb80e4748c10b66d08890d8"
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
