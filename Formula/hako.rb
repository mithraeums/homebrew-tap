class Hako < Formula
  desc "Coding agent in one C file: local models or 14 cloud providers"
  homepage "https://github.com/mithraeums/hako-code"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako-code.git", branch: "main"

  # hako shells out to the curl program for HTTPS
  uses_from_macos "curl"

  on_macos do
    url "https://github.com/mithraeums/hako-code/releases/download/v0.4.8/hako-code-macos-universal.tar.gz"
    sha256 "e76db317eeba80bed231d1b8766d33f1ac5c1a3fa6242d339dad301c551c9677"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako-code/releases/download/v0.4.8/hako-code-linux-x86_64.tar.gz"
      sha256 "4a660f3422c3f291723de937aaf49d6f89872d25e330e4999b8fb64e33180a9b"
    end
    on_arm do
      url "https://github.com/mithraeums/hako-code/releases/download/v0.4.8/hako-code-linux-arm64.tar.gz"
      sha256 "342652668fb853c3df7a6a3880c55f7c5ec9a9ddb0d56d0a1ef072e4c6b180e8"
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
