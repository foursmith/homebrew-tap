class Vl < Formula
  desc "Terminal workbench for browsing code, reviewing diffs, and making quick edits"
  homepage "https://github.com/foursmith/vl"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/foursmith/vl/releases/download/v0.3.1/vl_0.3.1_darwin_arm64.tar.gz"
      sha256 "afc01fe81607762410e7bbc56ffff0d5e512b04e31a89430e59edb71ad9c9d94"
    end
    on_intel do
      url "https://github.com/foursmith/vl/releases/download/v0.3.1/vl_0.3.1_darwin_x86_64.tar.gz"
      sha256 "aa4973f66d095ca4db4e2cc46542944fc1bc7c78e60f2f9a6cd1674b8e044392"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/foursmith/vl/releases/download/v0.3.1/vl_0.3.1_linux_arm64.tar.gz"
      sha256 "b74429bd0162ca3c4dff7e0ae795bcf5b9ac6f83564bd8a45529d14cb659b220"
    end
    on_intel do
      url "https://github.com/foursmith/vl/releases/download/v0.3.1/vl_0.3.1_linux_x86_64.tar.gz"
      sha256 "3b44df7cd562eff348835285ab37f75ad541bc012d650c29e0436c4df59452cb"
    end
  end

  def install
    bin.install "vl"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES.md", "licenses", "third_party"
  end

  test do
    assert_equal "vl #{version}", shell_output("#{bin}/vl --version").strip
  end
end
