# Generated for each release; edits here are overwritten by the next.
class Pike < Formula
  desc "Pi coding agent with a set of extensions built in, as one executable"
  homepage "https://github.com/voidwarriorchan/pike"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.3.0/pike-darwin-arm64.tar.gz"
      sha256 "d039c9ca33ae5cae3f8a2ea943e0dff7110e7ce69d48ce5086bed40920216b91"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.3.0/pike-darwin-x64.tar.gz"
      sha256 "032587d320b0caf8c8d40c5db7fdaf9dc2e15fdb11984aa45938712c8ea6337a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.3.0/pike-linux-arm64.tar.gz"
      sha256 "fd92b170958829135f89365f78f641e09490fcdb86c2d244b9235cc522c0763f"
    end
    on_intel do
      url "https://github.com/voidwarriorchan/pike/releases/download/v0.3.0/pike-linux-x64.tar.gz"
      sha256 "b4f7cf034663f9eda2083bedddf89e2ee56f93cd1b1118d0d82ec18806310dc2"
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
