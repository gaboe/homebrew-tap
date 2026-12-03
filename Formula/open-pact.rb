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
      url "https://github.com/gaboe/open-pact/releases/download/v0.10.2/open-pact-client-aarch64-apple-darwin"
      sha256 "b6a96c7a561e792685378a46958c911ecd17a3f64f3b8d6535ccef0350637ae4"
    end

    on_intel do
      url "https://github.com/gaboe/open-pact/releases/download/v0.10.2/open-pact-client-x86_64-apple-darwin"
      sha256 "2a7af2e0b41caa624dfe95420446e40cb80658dc3613c2f9b0099426219076ef"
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
    assert_match "open-pact-client 0.10.2", shell_output("#{bin}/open-pact-client --version")
  end
end
