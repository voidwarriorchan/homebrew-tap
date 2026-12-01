# Generated for each release; edits here are overwritten by the next.
class Pike < Formula
  desc "Pi coding agent with a set of extensions built in, as one executable"
  homepage "https://github.com/voidwarriorchan/pike"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.1.5/pike-darwin-arm64.tar.gz"
      sha256 "ed6f044b1a4f56e7fb4f6cf0277e09c98d4958fca10d1e25e0e421d426b3abd7"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.1.5/pike-darwin-x64.tar.gz"
      sha256 "cb11c9b47ea9ce52a5fa7184b9db72534da3cd1a787db12698bd6ae5a73c45d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.1.5/pike-linux-arm64.tar.gz"
      sha256 "a23ab9a42aa72fda40a182086a942a0cf5c9f98191ac5b95a190165364d9e690"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.1.5/pike-linux-x64.tar.gz"
      sha256 "b81aa641a2e58713c237dce99596f43ba675aea9448daed1472caaf488c02b04"
    end
  end

  def install
    (libexec/"pike").install Dir["*"]
    (libexec/"pike/update-command").write "brew upgrade #{full_name}\n"
    bin.install_symlink libexec/"pike/pike"
  end

  test do
    assert_match "pike #{version}", shell_output("#{bin}/pike --version")
  end
end
