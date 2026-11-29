class Litatoli < Formula
  desc "Cryptographic evidence engine for AI agent verification"
  homepage "https://litatoli.dev"
  version "0.1.0"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/kionowo/litatoli/releases/download/v#{version}/litatoli-aarch64-apple-darwin"
      sha256 "968e5e3c97469f9bb986a0d6da9fba0def529f65b7e1e0c36e2465da5c901386"
    end
    on_intel do
      url "https://github.com/kionowo/litatoli/releases/download/v#{version}/litatoli-x86_64-apple-darwin"
      sha256 "3f8ebee3ad7648ac412c1b3a16bc4a7730b73a367a67bd37583c349c58ae7c2b"
    end
  end

  def install
    bin.install Dir["litatoli-*"].first => "litatoli"
  end

  test do
    assert_match "Cryptographic evidence engine", shell_output("#{bin}/litatoli --help")
  end
end
