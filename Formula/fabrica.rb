class Fabrica < Formula
  include Language::Python::Virtualenv

  desc "File tools you'd otherwise find on ad-filled websites, run on your own computer"
  homepage "https://github.com/adriandrotar/fabrica"
  url "https://github.com/adriandrotar/fabrica/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "1c6ae24862bb3ca5eba5d0784cba1910798d3d28e9d096335a8e4fec29e7912a"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "pandoc"
  depends_on "python@3.13"
  depends_on "tesseract"
  depends_on "vips"
  depends_on "whisper.cpp"

  def install
    # Fabrica's own Python dependencies (pikepdf, Pillow, PyObjC for Apple's Vision) come from PyPI as wheels.
    virtualenv_create(libexec, "python3.13")
    system libexec/"bin/python", "-m", "pip", "install", "--no-cache-dir", "--quiet", buildpath
    bin.install_symlink libexec/"bin/fabrica"
  end

  def caveats
    <<~EOS
      To add Fabrica to Finder's right-click menu (Quick Actions):
        fabrica finder install
      Word, Excel and PowerPoint to PDF also need LibreOffice:
        brew install --cask libreoffice
      `fabrica doctor` shows what's ready.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fabrica --version")
    system formula_opt_bin("vips")/"vips", "black", testpath/"a.png", "8", "8"
    system bin/"fabrica", "convert", testpath/"a.png", "jpg"
    assert_path_exists testpath/"a.jpg"
  end
end
