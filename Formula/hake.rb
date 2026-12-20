class Hake < Formula
  desc "Vim-style terminal editor in one C file, with an AI pane built in"
  homepage "https://github.com/mithraeums/hako-edit"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako-edit.git", branch: "main"

  on_macos do
    url "https://github.com/mithraeums/hako-edit/releases/download/v0.2.3/hake-macos-universal.tar.gz"
    sha256 "ae20d7266aa3ca9b70fd732ff3f85044370603e06b9685812330de585f96bb30"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako-edit/releases/download/v0.2.3/hake-linux-x86_64.tar.gz"
      sha256 "0e63b5515a2b1ea4f80be5940a62c1aaeb8ae73ed4f54390fef1e85dd80e5b67"
    end
    on_arm do
      url "https://github.com/mithraeums/hako-edit/releases/download/v0.2.3/hake-linux-arm64.tar.gz"
      sha256 "d073e78c8cd9d7f37cd3fee28fb20c646811a63f3deda0157951ab2625427887"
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
