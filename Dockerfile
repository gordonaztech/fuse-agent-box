# The computer Fuse Agent works in: Node 22 and Python 3.12 (the public nikolaik/python-nodejs image), plus Chromium
# so the agent's browser opens in seconds instead of being installed on every job.
# Nothing private is in here: no keys, no user data, no Fuse code. The agent itself is sent to each computer when a job starts.
FROM nikolaik/python-nodejs:python3.12-nodejs22-slim@sha256:01bd0ee6b427cef591149886dfb81f3fd338097451e835426e64b519a4b23022
RUN apt-get update -qq \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends chromium fonts-liberation fonts-noto-color-emoji ca-certificates \
 && rm -rf /var/lib/apt/lists/* \
 && chromium --version
# Where the agent looks for the browser first.
ENV FUSE_CHROME=/usr/bin/chromium
LABEL org.opencontainers.image.source="https://github.com/gordonaztech/fuse-agent-box" \
      org.opencontainers.image.description="Fuse Agent's computer: Node 22, Python 3.12 and Chromium. No keys, no user data." \
      org.opencontainers.image.licenses="MIT"
