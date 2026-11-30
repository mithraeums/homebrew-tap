class Hako < Formula
  desc "Coding agent in one C file: local models or 14 cloud providers"
  homepage "https://github.com/mithraeums/hako-code"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako-code.git", branch: "main"

  # hako shells out to the curl program for HTTPS
  uses_from_macos "curl"

  on_macos do
    url "https://github.com/mithraeums/hako-code/releases/download/v0.4.5/hako-code-macos-universal.tar.gz"
    sha256 "0deeb6e8fbe2d5f235824b753ad104a8dc0e747289f02f6c80bc367ea28e18ac"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako-code/releases/download/v0.4.5/hako-code-linux-x86_64.tar.gz"
      sha256 "f32ea824aa7a063763de7fd1d5c0c94cb5adc829e5da75c4cb2b9b53f43127f7"
    end
    on_arm do
      url "https://github.com/mithraeums/hako-code/releases/download/v0.4.5/hako-code-linux-arm64.tar.gz"
      sha256 "bdb78a7c1e9ccde7291219bd9e73110894e25d05edbda05a7aaf3f87282e6dcf"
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
