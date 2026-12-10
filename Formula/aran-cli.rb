class AranCli < Formula
  desc "Local cache client for Aran MetaServer (WebDAV, SMB2, NFSv3, P2P, tray)"
  homepage "https://aran.ivjn.us"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.7.1/aran-client-darwin-arm64", using: :nounzip
      sha256 "3e531afe7460b3eb568f6e862bab6b1b0f41b6066d3fc5dc2507004ad43952ff"
    end

    on_intel do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.7.1/aran-client-darwin-amd64", using: :nounzip
      sha256 "60b50eafd3b498820a95b07a1e67f46252e6959944e5355ed747cfab2b6bbf88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.7.1/aran-client-linux-arm64", using: :nounzip
      sha256 "0e75fe64003cf31cbfebf5c9b1b81fb6f8a115b3f9f670fde512a2ff5155aae1"
    end

    on_intel do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.7.1/aran-client-linux-amd64", using: :nounzip
      sha256 "827de01493907687f3dbd3fd6f9c73a1a6c09ae4809de4955d87a8d743b0a173"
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
