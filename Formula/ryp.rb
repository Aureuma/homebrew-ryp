class Ryp < Formula
  desc "File encryption with passwords, key pairs and key thresholds"
  homepage "https://github.com/Aureuma/ryp"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Aureuma/ryp/releases/download/v0.10.0/ryp_0.10.0_darwin_arm64.tar.gz"
      sha256 "4eac1c7ab0da9e57a3ddcfc4da44e5a9bbf5f39c6a480964e2ccfe64c15024fd"
    end
    on_intel do
      url "https://github.com/Aureuma/ryp/releases/download/v0.10.0/ryp_0.10.0_darwin_amd64.tar.gz"
      sha256 "a2e33ba2595482b31bf6612ca39340e820bbc1f5cd674fb11cb2fcf0d39facdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Aureuma/ryp/releases/download/v0.10.0/ryp_0.10.0_linux_arm64.tar.gz"
      sha256 "69f75bf4e97fbf425610d7721b41de22b90a7c534479e3efdeffee27b47ecefe"
    end
    on_intel do
      url "https://github.com/Aureuma/ryp/releases/download/v0.10.0/ryp_0.10.0_linux_amd64.tar.gz"
      sha256 "9e0875e01a5833ded0bad2af824777d0d809451619806ba24e2dd84603773246"
    end
  end

  def install
    bin.install "ryp"
    doc.install "THIRD-PARTY-NOTICES.md"
  end

  test do
    assert_match "ryp #{version}", shell_output("#{bin}/ryp --version")

    (testpath/"password").write "test passphrase\n"
    (testpath/"wrong").write "another passphrase\n"
    (testpath/"note.txt").write "secret note\n"

    system bin/"ryp", "--password-file", "password", "--discard-inputs", "note.txt"
    refute_path_exists testpath/"note.txt"
    refute_match "secret note", (testpath/"note.txt.ryp").binread

    output = shell_output("#{bin}/ryp -d --password-file wrong --keep-inputs note.txt.ryp 2>&1", 1)
    assert_match "Invalid or insufficient credentials", output
    refute_path_exists testpath/"note.txt"

    system bin/"ryp", "-d", "--password-file", "password", "--keep-inputs", "note.txt.ryp"
    assert_equal "secret note\n", (testpath/"note.txt").read
  end
end
