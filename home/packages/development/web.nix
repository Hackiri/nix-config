# Web development tools and utilities
# Note: wget is in ../core/networking.nix (imported by layers/foundation.nix)
{pkgs, ...}: {
  home.packages = with pkgs; [
    #--------------------------------------------------
    # API Testing and Development
    #--------------------------------------------------
    httpie # Human-friendly HTTP client
    grpcurl # gRPC client for command-line

    #--------------------------------------------------
    # Load Testing and Benchmarking
    #--------------------------------------------------
    wrk # Modern HTTP benchmarking tool

    #--------------------------------------------------
    # Web Servers (uncomment as needed)
    #--------------------------------------------------
    # caddy # Modern, automatic HTTPS web server
    # http-server # Simple HTTP server
    # live-server # Live-reloading HTTP server

    #--------------------------------------------------
    # Tunneling and Exposure (uncomment as needed)
    #--------------------------------------------------
    # ngrok # Secure tunnels to localhost (requires manual install)
    # cloudflared # Cloudflare Tunnel client
  ];
}
