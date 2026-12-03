# Generated for each release; edits here are overwritten by the next.
class Pike < Formula
  desc "Pi coding agent with a set of extensions built in, as one executable"
  homepage "https://github.com/voidwarriorchan/pike"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.2.0/pike-darwin-arm64.tar.gz"
      sha256 "e14a90b02e8b6513b53f59563c2a6d575e87cb4116a436df9da1a73bf03f63da"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.2.0/pike-darwin-x64.tar.gz"
      sha256 "af739ab88b2fce0d35da36b11f2a55e8338cb6a575040221439390c99d45e4db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.2.0/pike-linux-arm64.tar.gz"
      sha256 "9a11b74a3e4fb117c196d89bc3885383c6fac6410c4ca828e14c8b7b92f03b1b"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.2.0/pike-linux-x64.tar.gz"
      sha256 "5eb0144c258f300731bbb7df48f7f97881a95334d147b492ab50a452bd189c83"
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
