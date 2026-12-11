class Vl < Formula
  desc "Terminal workbench for browsing code, reviewing diffs, and making quick edits"
  homepage "https://github.com/foursmith/vl"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/foursmith/vl/releases/download/v0.4.0/vl_0.4.0_darwin_arm64.tar.gz"
      sha256 "309dd299e9739422f54be11f003b99b6b108e23612d473984fff3f5efe679572"
    end
    on_intel do
      url "https://github.com/foursmith/vl/releases/download/v0.4.0/vl_0.4.0_darwin_x86_64.tar.gz"
      sha256 "bf9152c457ed91b6ede3727584816b77914625de63c51eb50e5d5802f9f5416a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/foursmith/vl/releases/download/v0.4.0/vl_0.4.0_linux_arm64.tar.gz"
      sha256 "47c972241c4944b2cc547667f34c2c7fcc6a41b12d8e69793c58554e64266fd6"
    end
    on_intel do
      url "https://github.com/foursmith/vl/releases/download/v0.4.0/vl_0.4.0_linux_x86_64.tar.gz"
      sha256 "f9a505f3ff3b1ba71d96425bbf2089380d035a829f47af6e48e359d2b4d013a5"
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
