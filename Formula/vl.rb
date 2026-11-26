class Vl < Formula
  desc "Terminal workbench for browsing code, reviewing diffs, and making quick edits"
  homepage "https://github.com/foursmith/vl"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/foursmith/vl/releases/download/v0.2.0/vl_0.2.0_darwin_arm64.tar.gz"
      sha256 "d651038e65b296d409764a30ade41ebb8e083565339c8b570da95409f6f008bc"
    end
    on_intel do
      url "https://github.com/foursmith/vl/releases/download/v0.2.0/vl_0.2.0_darwin_x86_64.tar.gz"
      sha256 "a13ad29149633a2e574f05b3dfe297dcc3f3296a37b8c89aa2130f88168b63fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/foursmith/vl/releases/download/v0.2.0/vl_0.2.0_linux_arm64.tar.gz"
      sha256 "37926dff65b28dc7fb65f14a2741424f5bbc3dd9c2a07fb28bcd669da838a0f3"
    end
    on_intel do
      url "https://github.com/foursmith/vl/releases/download/v0.2.0/vl_0.2.0_linux_x86_64.tar.gz"
      sha256 "645e80284922db6827fdead01153f467350f0298b22c9d5a73e6996f7cb20264"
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
