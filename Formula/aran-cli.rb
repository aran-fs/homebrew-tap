class AranCli < Formula
  desc "Local cache client for Aran MetaServer (WebDAV, SMB2, NFSv3, P2P, tray)"
  homepage "https://aran.ivjn.us"
  version "0.7.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.7.3/aran-client-darwin-arm64", using: :nounzip
      sha256 "962a061894f54b96a7ee4e597fde1f2e47bc0161acb5558f0e38a175d23a1095"
    end

    on_intel do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.7.3/aran-client-darwin-amd64", using: :nounzip
      sha256 "b1461e332b7c1495eeb64d2f659371868b5154a938dbf8757d0475d96fe89db2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.7.3/aran-client-linux-arm64", using: :nounzip
      sha256 "738c37d02aba443510a45fd55eb679a6dfc1910558ddfcb8e689432d2eee1788"
    end

    on_intel do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.7.3/aran-client-linux-amd64", using: :nounzip
      sha256 "849df750cbcb5b51717d62218eadab16af02daed48fff5f99b07cc603b6c268f"
    end
  end

  def install
    bin_file = Dir["aran-client-*"].first
    bin.install bin_file => "aran-cli"
    bin.install_symlink "aran-cli" => "aran-client"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aran-cli --version")
    assert_match version.to_s, shell_output("#{bin}/aran-client --version")
  end
end
