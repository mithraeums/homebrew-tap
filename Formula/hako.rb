class Hako < Formula
  desc "Coding agent in one C file: local models or 14 cloud providers"
  homepage "https://github.com/mithraeums/hako-code"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako-code.git", branch: "main"

  # hako shells out to the curl program for HTTPS
  uses_from_macos "curl"

  on_macos do
    url "https://github.com/mithraeums/hako-code/releases/download/v0.4.6/hako-code-macos-universal.tar.gz"
    sha256 "2a8c17ae504c2399a05e4192e4ca1508df9730d9cff5b969c80a84de3b0c5f0f"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako-code/releases/download/v0.4.6/hako-code-linux-x86_64.tar.gz"
      sha256 "c9d1202bf19258e8f91c7bf0cb15d1a693e886b23327a950d15993de588e5544"
    end
    on_arm do
      url "https://github.com/mithraeums/hako-code/releases/download/v0.4.6/hako-code-linux-arm64.tar.gz"
      sha256 "c890f20bcfd504be1c647c745dcf23525a5ed12463914e0dc56d48a195b5037c"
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
