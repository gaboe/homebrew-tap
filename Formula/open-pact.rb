# typed: strict
# frozen_string_literal: true

# Open Pact client formula.
class OpenPact < Formula
  desc "Verifiable security checks for personally owned devices"
  homepage "https://github.com/gaboe/open-pact"
  license "MIT"
  url "https://github.com/gaboe/open-pact/releases/download/v0.16.0/open-pact-client-aarch64-apple-darwin"
  sha256 "b4b5456c7a6bca14702c89f469614bbe9b784a192ce6eaaaaa2423a79a9729bd"
  depends_on :macos
  depends_on arch: :arm64

  # Generated from the published SHA256SUMS.
  def install
    bin.install "open-pact-client-aarch64-apple-darwin" => "open-pact-client"
  end

  test do
    assert_match "open-pact-client 0.16.0", shell_output("#{bin}/open-pact-client --version")
  end
end
