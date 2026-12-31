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
      url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.2.1/dotfiles-v3.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "c24a8845fda237cdc49006ea52e699268bc99a85747bf50bc8597ab3564a0ea3"
    end

    on_intel do
      url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.2.1/dotfiles-v3.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "d519bfeea006ff136cb6e8f526d942ff5847ff660a6fa3e865186d529877c69f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.2.1/dotfiles-v3.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bb204fb521b8624b0b5c49855c1316ba728a19fb92232fe09fce9b6f29ab6179"
    end

    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.2.1/dotfiles-v3.2.1-aarch64-unknown-linux-gnu.tar.gz"
        sha256 "15a73ad07218e33621f79296aef640d196ea3be18de36a9adf950e6e0355c6e4"
      else
        url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.2.1/dotfiles-v3.2.1-armv7-unknown-linux-gnueabihf.tar.gz"
        sha256 "18eb3b2db518dce9bca8f39ba5c5ddd0ea349ce8b7088c52d6354d232c474df8"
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
