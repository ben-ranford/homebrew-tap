class Glossleaf < Formula
  include Language::Python::Virtualenv

  desc "Add offline vocabulary hints to DRM-free EPUB files"
  homepage "https://github.com/ben-ranford/glossleaf-app"
  url "https://github.com/ben-ranford/glossleaf-app/releases/download/v1.0.2/glossleaf-1.0.2-py3-none-any.whl"
  sha256 "214610b10b9dcdd1fc4dc00c5ce687e78cc5cb96e778110885a224e76d3dc0f5"
  license "MIT"

  depends_on "epubcheck"
  depends_on "python@3.11"
  uses_from_macos "libxml2"
  uses_from_macos "libxslt"

  on_macos do
    resource "lxml" do
      url "https://files.pythonhosted.org/packages/96/f1/95133bde7af7afb1f5ba6090b674d826b7a518318bba54bbbb633b27865a/lxml-6.1.3-cp311-cp311-macosx_10_9_universal2.whl"
      sha256 "c66f858b82497173f73366795fc6ee8171620e75a338506d6b2e7bc16f5fca11"
    end

    resource "regex" do
      url "https://files.pythonhosted.org/packages/fe/7f/7e6fe01e96d25e8c24d0b0c5126fd7e904bd0dd25f720369878dacf41b90/regex-2026.11.23-cp311-cp311-macosx_10_9_universal2.whl"
      sha256 "c20e5769a9b9d7e8da59b553fc117f29acf269d54f1124de161abc19f226ed96"
    end

    on_arm do
      resource "msgpack" do
        url "https://files.pythonhosted.org/packages/56/3c/fc87d06bdfc99b302f4379f0eb34bb8695b6ecd90b965652d0a3195d1acd/msgpack-1.2.4-cp311-cp311-macosx_11_0_arm64.whl"
        sha256 "a4b47ec7422bef149223786a87df80067ac65bfc7c0565e5cf1dfbdc40acee50"
      end
    end

    on_intel do
      resource "msgpack" do
        url "https://files.pythonhosted.org/packages/64/cb/a3bd4d234c0f2f7e646b9be259b801c5d6a35c97f93dded4f722e6b80acd/msgpack-1.2.4-cp311-cp311-macosx_10_9_x86_64.whl"
        sha256 "1095b1ebcc8c9d3e70c51240b7160d8e9da66044e0a45c3ef8403d3a9ef0c5ad"
      end
    end
  end

  on_linux do
    on_arm do
      resource "lxml" do
        url "https://files.pythonhosted.org/packages/ab/29/8c24672f56807f119312f073f24204368574bd16b384ede861b5104b3a2b/lxml-6.1.3-cp311-cp311-manylinux2014_aarch64.manylinux_2_17_aarch64.whl"
        sha256 "4a579dfb9c835f8ab47f4b8ed33440cbc75b806b73297208e6ec2a33e903740b"
      end
      resource "msgpack" do
        url "https://files.pythonhosted.org/packages/05/a3/abebe12c1b589b7eeab60cb87dd5eb398fcf549bdafca8c30d8d73e48493/msgpack-1.2.4-cp311-cp311-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "0c75cfda0d3ccb1f6abc20e0608ad6b226e11f317b5ac297721504d2509e2bd9"
      end
      resource "regex" do
        url "https://files.pythonhosted.org/packages/86/94/f9fbeba0f863e0aed3ebbefd14f6ab0103be6758f74762d91e70370c4432/regex-2026.11.23-cp311-cp311-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "627f6279b459a3b57f63e03f1dfed3e9aba01bce57936e2ab6a1288203da2162"
      end
    end

    on_intel do
      resource "lxml" do
        url "https://files.pythonhosted.org/packages/71/69/ce2436d854c848c19fc9287143991f3fc76b8b4e9a0dbba8452e51dff264/lxml-6.1.3-cp311-cp311-manylinux2014_x86_64.manylinux_2_17_x86_64.whl"
        sha256 "49fbc2682a9306135b7ec49e93f97f9c26689b9b7f96ed2742d8d6497e994d13"
      end
      resource "msgpack" do
        url "https://files.pythonhosted.org/packages/03/41/ed5517a107628f6f7f3a1f46f19de3aca979bd1fc95861cb56ce0e4bcc02/msgpack-1.2.4-cp311-cp311-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl"
        sha256 "a45ceb5f199d5e388f28b550ba881096a3740d4bda10e661d77f59d9a2e8187a"
      end
      resource "regex" do
        url "https://files.pythonhosted.org/packages/a2/bd/142f89df2d5c053de4020e03d0a37705698f8b435aca8756ec70e7206547/regex-2026.11.23-cp311-cp311-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl"
        sha256 "ee25d1b8810f70fed8b28925f5620ad09f72b9ee9e526111666cffec29b24fc8"
      end
    end
  end

  resource "ftfy" do
    url "https://files.pythonhosted.org/packages/ab/6e/81d47999aebc1b155f81eca4477a616a70f238a2549848c38983f3c22a82/ftfy-6.3.1-py3-none-any.whl"
    sha256 "7c70eb532015cd2f9adb53f101fb6c7945988d023a085d127d1573dc49dd0083"
  end

  resource "langcodes" do
    url "https://files.pythonhosted.org/packages/dd/c1/d10b371bcba7abce05e2b33910e39c33cfa496a53f13640b7b8e10bb4d2b/langcodes-3.5.1-py3-none-any.whl"
    sha256 "b6a9c25c603804e2d169165091d0cdb23934610524a21d226e4f463e8e958a72"
  end

  resource "locate" do
    url "https://files.pythonhosted.org/packages/ab/0d/9b6f11382b2f9080b5a366d20e90b4c08e547b6cd08c2a206729e6bad47a/locate-1.1.1-py3-none-any.whl"
    sha256 "9e5e2f3516639240f4d975c08e95ae6a24ff4dd63d228f927541cdec30105755"
  end

  resource "wcwidth" do
    url "https://files.pythonhosted.org/packages/ca/77/61587cff9534a911b3116009f42de1edb2fa12bbb7c45ca92c4a415993f1/wcwidth-0.9.5-py3-none-any.whl"
    sha256 "ef205150ff317032d633de2d8ca26d03dc8d5ba6a00294f6acfd1d0cfe1365d6"
  end

  resource "wordfreq" do
    url "https://files.pythonhosted.org/packages/24/61/62835c475d69872d30689f284497853fe33fe1d6dd18f57346d13305861d/wordfreq-3.1.1-py3-none-any.whl"
    sha256 "4b1c6ecffc6198be3396d5cf871c4423ca71c907c231348d352dd54d62b97473"
  end

  def install
    wheel_dir = buildpath/"wheels"
    wheel_dir.mkpath
    resource_wheels = resources.map { |resource| stage_wheel(resource, wheel_dir) }
    app_wheel = stage_wheel(stable, wheel_dir)

    venv = virtualenv_create(libexec, "python3.11")
    venv.pip_install resource_wheels
    venv.pip_install_and_link app_wheel
  end

  private

  def stage_wheel(download, wheel_dir)
    wheel = wheel_dir/download.downloader.basename
    cp download.cached_download, wheel
    wheel
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glossleaf --version")
    input = testpath/"input.epub"
    output = testpath/"output.epub"
    epub = <<~PYTHON
      from zipfile import ZIP_DEFLATED, ZIP_STORED, ZipFile
      from sys import argv
      files = {
        "mimetype": "application/epub+zip",
        "META-INF/container.xml": """<container version="1.0" xmlns="urn:oasis:names:tc:opendocument:xmlns:container"><rootfiles><rootfile full-path="book.opf" media-type="application/oebps-package+xml"/></rootfiles></container>""",
        "book.opf": """<package xmlns="http://www.idpf.org/2007/opf" version="3.0" unique-identifier="id"><metadata xmlns:dc="http://purl.org/dc/elements/1.1/"><dc:identifier id="id">urn:uuid:33333333-3333-3333-3333-333333333333</dc:identifier><dc:title>Glossleaf test</dc:title><dc:language>en</dc:language><meta property="dcterms:modified">2026-11-30T00:00:00Z</meta></metadata><manifest><item id="nav" href="nav.xhtml" media-type="application/xhtml+xml" properties="nav"/><item id="chapter" href="chapter.xhtml" media-type="application/xhtml+xml"/></manifest><spine><itemref idref="chapter"/></spine></package>""",
        "nav.xhtml": """<html xmlns="http://www.w3.org/1999/xhtml" xmlns:epub="http://www.idpf.org/2007/ops"><head><title>Contents</title></head><body><nav epub:type="toc"><ol><li><a href="chapter.xhtml">Glossleaf test</a></li></ol></nav></body></html>""",
        "chapter.xhtml": """<html xmlns="http://www.w3.org/1999/xhtml"><head><title>Glossleaf test</title></head><body><p>An eddy spun in the water.</p></body></html>""",
      }
      with ZipFile(argv[1], "w") as archive:
          for path, content in files.items():
              archive.writestr(path, content, ZIP_STORED if path == "mimetype" else ZIP_DEFLATED)
    PYTHON
    system formula_opt_bin("python@3.11")/"python3.11", "-c", epub, input
    ENV.prepend_path "PATH", formula_opt_bin("epubcheck")
    system bin/"glossleaf", "annotate", input, "--output", output
    assert_path_exists output
    system formula_opt_bin("epubcheck")/"epubcheck", output
  end
end
