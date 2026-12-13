class Ferritemd < Formula
  desc "67 KB pure ARM64 assembly native macOS WYSIWYG Markdown reader & writer"
  homepage "https://github.com/vrtrhn/ferritemd"
  url "https://github.com/vrtrhn/ferritemd/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "c05f3f8b0812402062597dd6ebbaf4571af5f80757c4cff41ee96e8b18be5de9"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  def install
    system "make", "PREFIX=#{prefix}", "install"
  end

  def caveats
    <<~EOS
      To add FerriteMD.app to Applications, Spotlight, and Finder "Open With":
        ln -sf "#{opt_prefix}/FerriteMD.app" /Applications/FerriteMD.app
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ferritemd --version")
    assert_match "FerriteMD", shell_output("#{bin}/ferritemd --help")
  end
end
