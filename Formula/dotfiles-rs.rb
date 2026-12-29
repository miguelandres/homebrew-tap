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
      url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.0.2/dotfiles-v3.0.2-aarch64-apple-darwin.tar.gz"
      sha256 "44056dc2531c35d018807c462b940bc657ace8189ac5f5f9f2a67a0ced6473b6"
    end

    on_intel do
      url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.0.2/dotfiles-v3.0.2-x86_64-apple-darwin.tar.gz"
      sha256 "4961e24a00d87d98c6569448344302ff89248dd2943579f6c519f4a886569c7a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.0.2/dotfiles-v3.0.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "784bf9e0a5b5735db10cd7ce26d5db21f33903aa6955398f6e8863c1e4d27f78"
    end

    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.0.2/dotfiles-v3.0.2-aarch64-unknown-linux-gnu.tar.gz"
        sha256 "01710e1ff5c4816579ccbea2adf122fc13c2c2c17a439adb1aef71feb47f460a"
      else
        url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.0.2/dotfiles-v3.0.2-armv7-unknown-linux-gnueabihf.tar.gz"
        sha256 "6e50a40f711de876d773ee342f6bcc0ceea82d9000b2f3af21d1b02251754520"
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
