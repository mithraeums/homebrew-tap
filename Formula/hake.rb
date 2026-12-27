class Hake < Formula
  desc "Terminal editor in one C file: vim, emacs or nano keys, an agent in a pane"
  homepage "https://github.com/mithraeums/hako-edit"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako-edit.git", branch: "main"

  on_macos do
    url "https://github.com/mithraeums/hako-edit/releases/download/v0.2.4/hake-macos-universal.tar.gz"
    sha256 "64f8994c57e196b9b76717ceda3f50109e9212bb373926809a574e6d461dc718"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako-edit/releases/download/v0.2.4/hake-linux-x86_64.tar.gz"
      sha256 "b4b23dd69a294b9644e6c396d402459c2220e565c87c6adad0e33215d4db2887"
    end
    on_arm do
      url "https://github.com/mithraeums/hako-edit/releases/download/v0.2.4/hake-linux-arm64.tar.gz"
      sha256 "ba5460c1ce1eb45851189e5c63596c2cb7e10969ee09aafd90e236e1523e16e8"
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
