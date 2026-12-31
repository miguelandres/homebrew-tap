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
      url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.1.0/dotfiles-v3.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "da481070912087f6cf0122abbc1d0a82ebb33fd12f45f9dbbc7152e03f7fdd6f"
    end

    on_intel do
      url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.1.0/dotfiles-v3.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "18675c07e844c7fbd1099584125c9bc06f750d2508267f78187146a2fe08d2ad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.1.0/dotfiles-v3.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a96032daf953b0f6006da53ee366993e48c02707c01c804d3ffca1b70a28ec9d"
    end

    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.1.0/dotfiles-v3.1.0-aarch64-unknown-linux-gnu.tar.gz"
        sha256 "c1b22bd3a0b013e6278f57cb9ac08c11a22f1eab62436db15182512cd10633a8"
      else
        url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.1.0/dotfiles-v3.1.0-armv7-unknown-linux-gnueabihf.tar.gz"
        sha256 "980069cfafd99788690f1967fb1782a8850a3a88d70e0930117da6dbfc7baecf"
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
