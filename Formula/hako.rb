class Hako < Formula
  desc "Coding agent in one C file: local models or 14 cloud providers"
  homepage "https://github.com/mithraeums/hako-code"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako-code.git", branch: "main"

  # hako shells out to the curl program for HTTPS
  uses_from_macos "curl"

  on_macos do
    url "https://github.com/mithraeums/hako-code/releases/download/v0.4.7/hako-code-macos-universal.tar.gz"
    sha256 "399f6da819b8cb93953a89311ff8cedede21d5ba7b148c200eabdafabdb97cf1"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako-code/releases/download/v0.4.7/hako-code-linux-x86_64.tar.gz"
      sha256 "c62e690beb29751cf142e2a5aa5019833000b47fa5f8dee5887bebaf01d9da60"
    end
    on_arm do
      url "https://github.com/mithraeums/hako-code/releases/download/v0.4.7/hako-code-linux-arm64.tar.gz"
      sha256 "09b5ce85bcd8a4a1621ef510486f64a5001a58e2bef00cee19b92513d25f2c7e"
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
