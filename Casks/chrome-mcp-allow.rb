cask "chrome-mcp-allow" do
  version "0.0.5"
  sha256 "9714297b030ac063cac2829c369e30c2904eb5ba2eaeae31d4ef369c7bc2ba8e"

  url "https://github.com/rxliuli/chrome-mcp-allow/releases/download/v#{version}/ChromeMCPAllow-macos.dmg"
  name "Chrome MCP Allow"
  desc "Menu bar utility that auto-approves Chrome remote debugging prompts by client ancestry"
  homepage "https://github.com/rxliuli/chrome-mcp-allow"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Chrome MCP Allow.app"

  zap trash: [
    "~/Library/Application Support/ChromeMCPAllow",
    "~/Library/Logs/ChromeMCPAllow.log",
    "~/Library/Logs/ChromeMCPAllow.log.1",
  ]
end
