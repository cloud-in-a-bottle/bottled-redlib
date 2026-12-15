# Bottled Redlib container.
#
# Runs Nachtalb's Redlib fork (https://github.com/Nachtalb/redlib)
# from its published image, pinned by digest.  Upstream
# redlib-org/redlib no longer works against Reddit: as of
# 2026-10-30 every page, on v0.36.0 and on v0.40.0 alike, fails
# with "Failed to parse page JSON data: expected value at line 1
# column 1".  The fork fetches through Reddit's GraphQL API and
# the website's anonymous token_v2 instead, and the public
# instances that still work run it.  It is patched far more
# often than upstream, so check its commits when Reddit breaks
# things again.
#
# The fork publishes a ready-built image (a static musl binary
# on distroless, ~16 MB), so there is no Rust build here; the
# upstream-image bug that made us build from source before
# (redlib-org/redlib#551) does not apply to this build.
#
# Since 2026-11-23 the fork cuts dated releases
# (https://github.com/Nachtalb/redlib/releases).  To upgrade, pick
# a newer release tag, update the tag and the index digest below,
# and update the commit in NOTICE.
FROM ghcr.io/nachtalb/redlib:2026.1123.1@sha256:ae0a3f7a7a10401848a194257832efd69b4d8240a39e6b6501f869ff071b05fd

# The image runs `redlib` as uid 65532 and binds 0.0.0.0:8080.
# It has no shell or wget; the router probes /settings over HTTP.

# Enable RSS feeds (/r/<sub>.rss, /user/<u>.rss, etc.).  Redlib only serves
# RSS when REDLIB_ENABLE_RSS=on; otherwise those paths say
# "RSS is disabled on this instance."
ENV REDLIB_ENABLE_RSS=on
