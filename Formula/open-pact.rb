# typed: strict
# frozen_string_literal: true

# Open Pact client formula.
class OpenPact < Formula
  desc "Verifiable security checks for personally owned devices"
  homepage "https://github.com/gaboe/open-pact"
  license "MIT"
  url "https://github.com/gaboe/open-pact/releases/download/v0.15.1/open-pact-client-aarch64-apple-darwin"
  sha256 "2915aadf861a37b383dfb72d1373522e13343e44ca29ae7193a94713c2729f65"
  depends_on :macos
  depends_on arch: :arm64

  # Generated from the published SHA256SUMS.
  def install
    bin.install "open-pact-client-aarch64-apple-darwin" => "open-pact-client"
  end

  test do
    assert_match "open-pact-client 0.15.1", shell_output("#{bin}/open-pact-client --version")
  end
end
