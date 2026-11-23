class Vl < Formula
  desc "Terminal workbench for browsing code, reviewing diffs, and making quick edits"
  homepage "https://github.com/foursmith/vl"
  version "0.1.5"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/foursmith/vl/releases/download/v0.1.5/vl_0.1.5_darwin_arm64.tar.gz"
      sha256 "307e04ba684e15890585d28e63757310a152beb5ae15559f551aa098df03bd0d"
    end
    on_intel do
      url "https://github.com/foursmith/vl/releases/download/v0.1.5/vl_0.1.5_darwin_x86_64.tar.gz"
      sha256 "ee3c5827351f30cbb677714c0308dad409e432a706803cce8b96c45a0a3f0d47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/foursmith/vl/releases/download/v0.1.5/vl_0.1.5_linux_arm64.tar.gz"
      sha256 "6587dec8f5785dcda58d40f5a524443a3524861187487cc65916fbeb57af2a49"
    end
    on_intel do
      url "https://github.com/foursmith/vl/releases/download/v0.1.5/vl_0.1.5_linux_x86_64.tar.gz"
      sha256 "bf79ded9688797e2c80de1fcdfe0c099791e2f49f82dddab357a542ee3d19deb"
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
