class ShellyCli < Formula
  desc "Command-line interface for Shelly smart home devices with full BLE support"
  homepage "https://github.com/tj-smith47/shelly-cli"
  license "Apache-2.0"
  version "0.14.12"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/tj-smith47/shelly-cli/releases/download/v0.14.12/shelly_darwin_amd64.tar.gz"
      sha256 "8e34f8a186de1a5356d206168ee3618fca87372f1ece45d08938af9103f06ac8"
    elsif Hardware::CPU.arm?
      url "https://github.com/tj-smith47/shelly-cli/releases/download/v0.14.12/shelly_darwin_arm64.tar.gz"
      sha256 "f4ff728cd0b769f8202013062a114e5463dc2de4b52326dd8e3bd441d1ad3580"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/tj-smith47/shelly-cli/releases/download/v0.14.12/shelly_linux_amd64.tar.gz"
      sha256 "e3bca20883cc6564aa54cf56c8c41bd4af103b8a2ca47076e48d75f464b24f38"
    elsif Hardware::CPU.arm?
      url "https://github.com/tj-smith47/shelly-cli/releases/download/v0.14.12/shelly_linux_arm64.tar.gz"
      sha256 "1582f227368453d06c553b9d779b3d8b490aa715622d4b3d2ed34dcd72573107"
    end
  end

  def install
    bin.install "shelly"

    # Install completions if present
    if File.exist?("completions/shelly.bash")
      bash_completion.install "completions/shelly.bash" => "shelly"
    end
    if File.exist?("completions/shelly.zsh")
      zsh_completion.install "completions/shelly.zsh" => "_shelly"
    end
    if File.exist?("completions/shelly.fish")
      fish_completion.install "completions/shelly.fish"
    end
  end

  test do
    system "#{bin}/shelly", "--version"
  end
end
