class MecabUnidic < Formula
  desc "Morphological analyzer for MeCab"
  homepage "https://clrd.ninjal.ac.jp/unidic/en/"
  url "https://clrd.ninjal.ac.jp/unidic_archive/2302/unidic-cwj-202302.zip"
  version "3.1.0"
  sha256 "601bc4b0af794d3c20c2089771b8771209390e1b35b0f20c85cf0a10c9a98c6d"
  license any_of: ["GPL-2.0-only", "LGPL-2.1-only", "BSD-3-Clause"]

  livecheck do
    url "https://clrd.ninjal.ac.jp/unidic/en/back_number_en.html"
    regex(/href=.*?unidic-mecab[._-]v?(\d+(?:\.\d+)+)[._-]src\.zip/i)
  end

  depends_on "mecab"

  link_overwrite "lib/mecab/dic"

  deny_network_access!

  def install
    prefix.install "license/AUTHORS"
    prefix.install "license/COPYING"
    (lib/"mecab/dic/unidic").install "char.bin"
    (lib/"mecab/dic/unidic").install "dicrc"
    (lib/"mecab/dic/unidic").install "matrix.bin"
    (lib/"mecab/dic/unidic").install "sys.dic"
    (lib/"mecab/dic/unidic").install "unk.dic"
  end

  def caveats
    <<~EOS
      To enable mecab-unidic dictionary, add to #{HOMEBREW_PREFIX}/etc/mecabrc:
        dicdir = #{HOMEBREW_PREFIX}/lib/mecab/dic/unidic
    EOS
  end

  test do
    (testpath/"mecabrc").write <<~EOS
      dicdir = #{HOMEBREW_PREFIX}/lib/mecab/dic/unidic
    EOS

    pipe_output("mecab --rcfile=#{testpath}/mecabrc", "すもももももももものうち\n", 0)
  end
end
