# fuse-agent-box

The computer image [Fuse](https://usefuse.io) Agent works in.

It is the public `nikolaik/python-nodejs:python3.12-nodejs22-slim` image with Chromium and a few fonts added, so the
agent's browser opens in seconds. The whole recipe is the `Dockerfile` in this folder.

- Nothing private is in the image: no keys, no user data, no Fuse code.
- It is built in the open by GitHub Actions (`.github/workflows/image.yml`) and published at
  `ghcr.io/gordonaztech/fuse-agent-box`.
- Fuse starts it by its exact digest (`sha256:...`), so the image cannot be swapped without a code change.

To check an image against this recipe, build it yourself:

```bash
docker build --platform linux/amd64 -t fuse-agent-box .
```
