class Vl < Formula
  desc "Terminal workbench for browsing code, reviewing diffs, and making quick edits"
  homepage "https://github.com/foursmith/vl"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/foursmith/vl/releases/download/v0.3.2/vl_0.3.2_darwin_arm64.tar.gz"
      sha256 "d7e1d09fabf507770619a7aa1f0bdbfbe78e262bdd42ce7181e3556faad58c1d"
    end
    on_intel do
      url "https://github.com/foursmith/vl/releases/download/v0.3.2/vl_0.3.2_darwin_x86_64.tar.gz"
      sha256 "8508f762ddbe4baf390d99aad1374e95a00854b60e816f182a39d7f440d4b5fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/foursmith/vl/releases/download/v0.3.2/vl_0.3.2_linux_arm64.tar.gz"
      sha256 "4e04488ab10a10bf0479ee38720219b1ceae1103b4468c864928585f8411c05a"
    end
    on_intel do
      url "https://github.com/foursmith/vl/releases/download/v0.3.2/vl_0.3.2_linux_x86_64.tar.gz"
      sha256 "867cf01532d2d7d23fa496e1c220be63e92ac51c545977667366bc262e175e24"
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
