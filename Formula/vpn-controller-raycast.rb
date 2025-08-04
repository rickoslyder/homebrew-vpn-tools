class VpnControllerRaycast < Formula
  desc "Raycast extension for controlling VPN Exit Controller"
  homepage "https://github.com/rickoslyder/vpn-controller-raycast"
  url "https://github.com/rickoslyder/vpn-controller-raycast/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "placeholder_sha256_will_be_updated_on_release"
  version "1.0.0"
  license "MIT"

  depends_on "node"

  def install
    # Install extension files
    libexec.install Dir["*"]
    
    # Install dependencies
    system "npm", "ci", "--production", "--prefix", libexec
    
    # Install CLI dependencies if present
    if File.exist?("#{libexec}/cli/package.json")
      system "npm", "ci", "--production", "--prefix", "#{libexec}/cli"
    end
    
    # Create wrapper script
    (bin/"vpn-raycast").write <<~EOS
      #!/bin/bash
      export NODE_PATH="#{libexec}/node_modules:#{libexec}/cli/node_modules"
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/cli/index.js" "$@"
    EOS
    
    chmod 0755, bin/"vpn-raycast"
  end

  def post_install
    ohai "VPN Exit Controller Raycast Extension installed!"
    ohai "Run 'vpn-raycast config' to configure the extension"
    ohai "Open Raycast and search for 'VPN' to use the extension"
  end

  def caveats
    <<~EOS
      The VPN Exit Controller Raycast extension has been installed.
      
      Quick Start:
        1. Configure the extension:
           vpn-raycast config
        
        2. Check installation status:
           vpn-raycast status
        
        3. Open Raycast and search for "VPN"
      
      Commands available in Raycast:
        - VPN Control Center: Main dashboard
        - Manage Active Nodes: Monitor running nodes
        - Toggle VPN [country]: Quick toggle
        - Proxy URLs: View proxy endpoints
      
      Note: Raycast must be installed separately on macOS.
      Install Raycast from: https://www.raycast.com
    EOS
  end

  test do
    # Test CLI tool
    assert_match version.to_s, shell_output("#{bin}/vpn-raycast --version")
    
    # Test that the extension files are present
    assert_predicate libexec/"package.json", :exist?
    assert_predicate libexec/"src/index.tsx", :exist?
    
    # Test Node.js compatibility
    system "node", "--version"
  end
end