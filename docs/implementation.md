# Implementation plan

1. Preserve the publicly served homepage and add canonical metadata, robots.txt
   and sitemap.xml. Build the static output and check the content on both architectures.
2. Publish the source-only repository; pin its exact Git revision in NixOS.
3. Separate www from the apex virtual host, redirect only the catch-all location,
   preserve exact Matrix discovery responses. Test actual Nginx behavior in isolation.
4. Verify native builds before integration/activation; retain the previous system
   generation and mutable site root as rollback options. Verify public URLs afterward.
