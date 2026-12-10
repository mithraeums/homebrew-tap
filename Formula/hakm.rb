class Hakm < Formula
  desc "LLM inference engine in plain C, no llama.cpp or Python"
  homepage "https://github.com/mithraeums/hako"
  license "GPL-3.0-or-later"

  head "https://github.com/mithraeums/hako.git", branch: "main"

  on_macos do
    url "https://github.com/mithraeums/hako/releases/download/v0.0.13/hakm-macos-universal.tar.gz"
    sha256 "8317aa9a7a2b7af68216d772e538d74537f8ba25705f1f45884fac9191132c43"
  end

  on_linux do
    on_intel do
      url "https://github.com/mithraeums/hako/releases/download/v0.0.13/hakm-linux-x86_64.tar.gz"
      sha256 "661e712bda49976d43b345a392aedc59e68c3af21b23c7337457a09006694d0e"
    end
    on_arm do
      url "https://github.com/mithraeums/hako/releases/download/v0.0.13/hakm-linux-arm64.tar.gz"
      sha256 "f2103ef4e59848ec5a721067ed83f8771ad93c5bdf45817a01a7d02037b3e3c4"
    end
  end

  def install
    system "make", "hakm" if build.head?
    bin.install "hakm"
  end

  test do
    assert_match(/hakm v\d/, shell_output("#{bin}/hakm --version"))
  end
end
