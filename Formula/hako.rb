class Hako < Formula
  desc "Coding agent in one C file: local models or 14 cloud providers"
  homepage "https://github.com/mithraeums/hako-code"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako-code.git", branch: "main"

  # hako shells out to the curl program for HTTPS
  uses_from_macos "curl"

  on_macos do
    url "https://github.com/mithraeums/hako-code/releases/download/v0.4.10/hako-code-macos-universal.tar.gz"
    sha256 "580d3eda43abb70c51b5d7120a298264e52a613c62429c6aefba2b7f6c9c957f"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako-code/releases/download/v0.4.10/hako-code-linux-x86_64.tar.gz"
      sha256 "be72120544dc81c02990b53a75fb252d7b980ebff650a67251e712e9c47d529b"
    end
    on_arm do
      url "https://github.com/mithraeums/hako-code/releases/download/v0.4.10/hako-code-linux-arm64.tar.gz"
      sha256 "bc74164e3fe72864c9d2b62dd06859bb8506ea8d317496d6ca33645656537f40"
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
