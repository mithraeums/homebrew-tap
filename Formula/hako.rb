class Hako < Formula
  desc "Coding agent in one C file: local models or 14 cloud providers"
  homepage "https://github.com/mithraeums/hako-code"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako-code.git", branch: "main"

  # hako shells out to the curl program for HTTPS
  uses_from_macos "curl"

  on_macos do
    url "https://github.com/mithraeums/hako-code/releases/download/v0.4.11/hako-code-macos-universal.tar.gz"
    sha256 "930150fc3b66d475cdf2acbcc7aa8635540290cd44058aeeb3b9bb6e7ff398e6"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako-code/releases/download/v0.4.11/hako-code-linux-x86_64.tar.gz"
      sha256 "7b741e7ae23f65898018e015a7ca5d591633695155e56c03c8e78a00effa57f9"
    end
    on_arm do
      url "https://github.com/mithraeums/hako-code/releases/download/v0.4.11/hako-code-linux-arm64.tar.gz"
      sha256 "7df8805551e4c4c19f554bfcd2a437cfdeb2049a000f935aa87fd2f494acf846"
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
