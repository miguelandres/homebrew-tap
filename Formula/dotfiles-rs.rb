class DotfilesRs < Formula
  desc "Dotfiles management framework"
  homepage "https://github.com/miguelandres/dotfiles"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.2.2/dotfiles-v3.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "903ce249ffa9b5e45441b24fb41af02fdbcc5c23faf01c09e689265157b50dc4"
    end

    on_intel do
      url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.2.2/dotfiles-v3.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "ee0e1147f7b29ceb40d5d3b632f77ddc01ce189031be85ef7622f0be23638778"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.2.2/dotfiles-v3.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "102632883ac96650f1911788676535ee05cb31c7a1f63f264cee78af8a43b223"
    end

    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.2.2/dotfiles-v3.2.2-aarch64-unknown-linux-gnu.tar.gz"
        sha256 "3cdd39ba6f9da73f4c7c008f4c372fd4a279c47baa815611f3f8c44cccf3e2c5"
      else
        url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.2.2/dotfiles-v3.2.2-armv7-unknown-linux-gnueabihf.tar.gz"
        sha256 "e93a94b75fa13f2a12a474fe887220959ec2a2c3df4ab5e327831ec08e1a8a71"
      end
    end
  end

  def install
    bin.install "dotfiles"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotfiles --version")
  end
end
