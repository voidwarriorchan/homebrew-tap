# Generated for each release; edits here are overwritten by the next.
class Pike < Formula
  desc "Pi coding agent with a set of extensions built in, as one executable"
  homepage "https://github.com/voidwarriorchan/pike"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.4.0/pike-darwin-arm64.tar.gz"
      sha256 "f41e0f857ffee9884ce6be7ae9249657ae8f719c9d62dba862f5bb85109c117b"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.4.0/pike-darwin-x64.tar.gz"
      sha256 "c3be7d3ef4f3d76b02859b7a4a2ac099ef6231cc503a9d938061bb8359754467"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.4.0/pike-linux-arm64.tar.gz"
      sha256 "8dce68da72c01709ec84e48f9f695d1e4b2e6cc637d4aa2138ca298368ed2621"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.4.0/pike-linux-x64.tar.gz"
      sha256 "74735da1460b0c65da0906cbbc62a3349254e23ad9c5314e6dc665dba0185199"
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
