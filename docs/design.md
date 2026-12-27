# Unixteletype website

Keep website source independent from host configuration. The static package
is immutable and buildable on aarch64-darwin and x86_64-linux. NixOS pins
the GitHub revision and serves its output with the existing Nginx tunnel.
The bare domain permanently redirects to www and preserves the two Matrix
discovery endpoints. No billing, credential, tunnel, or other website changes.
The existing placeholder is the initial content; redesign is separate.
