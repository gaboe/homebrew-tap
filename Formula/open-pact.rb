# typed: strict
# frozen_string_literal: true

# Open Pact client formula.
class OpenPact < Formula
  desc "Verifiable security checks for personally owned devices"
  homepage "https://github.com/gaboe/open-pact"
  license "MIT"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/gaboe/open-pact/releases/download/v0.12.0/open-pact-client-aarch64-apple-darwin"
      sha256 "df2a323aa88016388c8aaf407535158fd9c165412b2d757b752b74f586e09805"
    end

    on_intel do
      url "https://github.com/gaboe/open-pact/releases/download/v0.12.0/open-pact-client-x86_64-apple-darwin"
      sha256 "cb007a505902b91de35b8538787daac28d0b94b2a96d9f6532fdae4880ca84c3"
    end
  end

  # Generated from the published SHA256SUMS.
  def install
    if Hardware::CPU.arm?
      bin.install "open-pact-client-aarch64-apple-darwin" => "open-pact-client"
    else
      bin.install "open-pact-client-x86_64-apple-darwin" => "open-pact-client"
    end
  end

  test do
    assert_match "open-pact-client 0.12.0", shell_output("#{bin}/open-pact-client --version")
  end
end
