class Hako < Formula
  desc "Coding agent in one C file: local models or 14 cloud providers"
  homepage "https://github.com/mithraeums/hako-code"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako-code.git", branch: "main"

  # hako shells out to the curl program for HTTPS
  uses_from_macos "curl"

  on_macos do
    url "https://github.com/mithraeums/hako-code/releases/download/v0.4.9/hako-code-macos-universal.tar.gz"
    sha256 "651a7cd714971d67da7b2655f1acd034185386f6a965c16b16ec8e2d6047e4dd"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako-code/releases/download/v0.4.9/hako-code-linux-x86_64.tar.gz"
      sha256 "4c9f9294e1a485a389f39dfda6430c7da51e6d4f73c1ba9ec5ad75f0f48536a8"
    end
    on_arm do
      url "https://github.com/mithraeums/hako-code/releases/download/v0.4.9/hako-code-linux-arm64.tar.gz"
      sha256 "191be6e62b327b77b33075a6560d5d18cf51488c85a2e1db86165f6e4a7ee04d"
    end
  end

  def install
    system "make", "WEB=1" if build.head?
    bin.install "hako"
  end

  test do
    assert_match(/hako v\d/, shell_output("#{bin}/hako --version"))
  end
end
