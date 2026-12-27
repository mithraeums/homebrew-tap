class Hake < Formula
  desc "Terminal editor in one C file: vim, emacs or nano keys, an agent in a pane"
  homepage "https://github.com/mithraeums/hako-edit"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako-edit.git", branch: "main"

  on_macos do
    url "https://github.com/mithraeums/hako-edit/releases/download/v0.2.5/hake-macos-universal.tar.gz"
    sha256 "d134b0b90ca0b0926d125b8029ead12edcea44c96543ea7f2edc99b65e710196"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako-edit/releases/download/v0.2.5/hake-linux-x86_64.tar.gz"
      sha256 "b5fa78398868384d6c54858ecb80ac9b3b97c8c069e90a713f2926eecda3681b"
    end
    on_arm do
      url "https://github.com/mithraeums/hako-edit/releases/download/v0.2.5/hake-linux-arm64.tar.gz"
      sha256 "f494fc3f9fefad4ea51c66dddb949ddf2be985875b1011a08efbd6971aaa7769"
    end
  end

  def install
    system "make" if build.head?
    bin.install "hake"
  end

  test do
    assert_match(/hake v\d/, shell_output("#{bin}/hake --version"))
  end
end
