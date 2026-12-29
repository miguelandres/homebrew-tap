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
      url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.0.1/dotfiles-v3.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "e2af2393096ba0bd532a658c9f09bc6dee772f203ebd316e058b83ef3239a5eb"
    end

    on_intel do
      url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.0.1/dotfiles-v3.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "d83cfd46b992e01571c4751bf646766798004f9e3cf9c2506a2596d3ebfc012f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.0.1/dotfiles-v3.0.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "08617fcaff2293c32bbec0ad8c2789cb97636fdbf3894367753f9c372560f655"
    end

    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.0.1/dotfiles-v3.0.1-aarch64-unknown-linux-gnu.tar.gz"
        sha256 "e816573b2e46c23077dade5c26b980a78087252639894baa9b63a09b35d9cf93"
      else
        url "https://github.com/miguelandres/dotfiles-rs/releases/download/v3.0.1/dotfiles-v3.0.1-armv7-unknown-linux-gnueabihf.tar.gz"
        sha256 "6f639e0b1de3d2d15678c6e13cca23a2828166536a40b8a85bcd038335371075"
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
