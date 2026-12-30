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
      url "https://github.com/alexrlocke/rexide/releases/download/v0.2.1/rexide-aarch64-macos.tar.gz"
      sha256 "cb59378cb6938df4b03d00588c1edb0295b38622a100fd99debb919738ee6550"
    end
    on_intel do
      url "https://github.com/alexrlocke/rexide/releases/download/v0.2.1/rexide-x86_64-macos.tar.gz"
      sha256 "9cd8a047ef8bb34b2e1c5d28caddd982619d55da609448d67326e3032a6db683"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexrlocke/rexide/releases/download/v0.2.1/rexide-aarch64-linux.tar.gz"
      sha256 "4e80c12d6785c4bd7020cb801d3bfbee87e99d47a59f547ed217ca5dd0f652ea"
    end
    on_intel do
      url "https://github.com/alexrlocke/rexide/releases/download/v0.2.1/rexide-x86_64-linux.tar.gz"
      sha256 "9173a266aaaf118aa3cef0fa60cbd4b2d927bc8604f88c49c71e26261a5ba823"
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
