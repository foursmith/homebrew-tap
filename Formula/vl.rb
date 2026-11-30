class Vl < Formula
  desc "Terminal workbench for browsing code, reviewing diffs, and making quick edits"
  homepage "https://github.com/foursmith/vl"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/foursmith/vl/releases/download/v0.3.0/vl_0.3.0_darwin_arm64.tar.gz"
      sha256 "3441eedc4afed619529a89d10b7837e19182b240e47ae57cffe22044d1ddb1fa"
    end
    on_intel do
      url "https://github.com/foursmith/vl/releases/download/v0.3.0/vl_0.3.0_darwin_x86_64.tar.gz"
      sha256 "b6eb7021e525a07b94013c2905f64dfa94995dc485c4709ff2f89f5cf685cd9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/foursmith/vl/releases/download/v0.3.0/vl_0.3.0_linux_arm64.tar.gz"
      sha256 "dea51d7333bc5af7e85ed75448cec0629409bd88e49112d597d8c44012a52e9a"
    end
    on_intel do
      url "https://github.com/foursmith/vl/releases/download/v0.3.0/vl_0.3.0_linux_x86_64.tar.gz"
      sha256 "8fd79d52d601c13704396c2db9f2cb77dbae8c7390b2afe95e26a1bde6b4799e"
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
