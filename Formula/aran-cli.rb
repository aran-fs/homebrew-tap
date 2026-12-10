class AranCli < Formula
  desc "Local cache client for Aran MetaServer (WebDAV, SMB2, NFSv3, P2P, tray)"
  homepage "https://aran.ivjn.us"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.6.3/aran-client-darwin-arm64", using: :nounzip
      sha256 "05bde269993040dda677920efb9f30958ac4afddc3983fd978914fa1bb15e288"
    end

    on_intel do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.6.3/aran-client-darwin-amd64", using: :nounzip
      sha256 "03c943deff92bad51d2f9e73ee707ba8e99296026247f03381eae1ecff765180"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.6.3/aran-client-linux-arm64", using: :nounzip
      sha256 "93d3b47997029a6769d3f8aea75e1447f55ca6a3fca815dd1c020043450df152"
    end

    on_intel do
      url "https://github.com/aran-fs/aran-cli/releases/download/v0.6.3/aran-client-linux-amd64", using: :nounzip
      sha256 "493d3717420f0d7df456b13e2c018f3508a085fc02d00695ea1a774ee92b0614"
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
