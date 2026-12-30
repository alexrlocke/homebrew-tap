# Edit this in alexrlocke/rexide, at .github/homebrew/rexide.rb. Each release
# sets the urls and checksums and copies it to alexrlocke/homebrew-tap.
class Rexide < Formula
  desc "Fast, configurable fuzzy picker for Rex"
  homepage "https://github.com/alexrlocke/rexide"
  license "MIT"

  depends_on "bat"
  depends_on "ripgrep"

  on_macos do
    on_arm do
      url "https://github.com/alexrlocke/rexide/releases/download/v0.2.0/rexide-aarch64-macos.tar.gz"
      sha256 "70eb8a3561af76ff8812f3a4671645a9a88c69ed5e8191ce6a65a28ed9e66c74"
    end
    on_intel do
      url "https://github.com/alexrlocke/rexide/releases/download/v0.2.0/rexide-x86_64-macos.tar.gz"
      sha256 "2dfbaa18c7239adbd34ada018e16dda1593843986e128968809ac5960bf1a585"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexrlocke/rexide/releases/download/v0.2.0/rexide-aarch64-linux.tar.gz"
      sha256 "555962663a9a83efdd4c6eb5f47302e55cff76b3cf20d831c1ad8e817e37006b"
    end
    on_intel do
      url "https://github.com/alexrlocke/rexide/releases/download/v0.2.0/rexide-x86_64-linux.tar.gz"
      sha256 "18e4d45f5e00761862a7a559ca7aefc166e022332fa6e8e3190e46bd27916e79"
    end
  end

  def install
    bin.install "bin/rexide"
    # rexide setup finds the Lua files in ../share/rexide from the binary
    share.install "share/rexide"
  end

  def caveats
    <<~EOS
      To add rexide to Rex's config:
        rexide setup
        rex config reload

      The editor plugins are in:
        #{opt_share}/rexide/nvim
        #{opt_share}/rexide/vim
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/rexide version").strip
    assert_match "share/rexide/lua", shell_output("#{bin}/rexide setup --print")
  end
end
