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
      url "https://github.com/gaboe/open-pact/releases/download/v0.11.0/open-pact-client-aarch64-apple-darwin"
      sha256 "7f0e4ff6e50ce5bfc1c6e0aef0f27e0017e7518219c2655c83b5286c859f8884"
    end

    on_intel do
      url "https://github.com/gaboe/open-pact/releases/download/v0.11.0/open-pact-client-x86_64-apple-darwin"
      sha256 "1abafbdb33e5d28af580d0a3e16978ef5c918c4819966d12f33244ae9edded0d"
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
    assert_match "open-pact-client 0.11.0", shell_output("#{bin}/open-pact-client --version")
  end
end
