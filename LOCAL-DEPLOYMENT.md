
# ARM64 Deployment Configuration

## 1. Project

- Fork: https://github.com/1dok/ysp-tmx
- Upstream: https://github.com/tmxk2020/ysp-live
- Deployment branch: arm64-deploy
- Target platform: ARM64 (openwrt / iStoreOS)

## 2. Network Configuration

Docker network mode: host

| Service | Configuration |
|---|---|
| Python HTTP | 0.0.0.0:8769 |
| Node Engine | 127.0.0.1:18789 |
| Node Gateway | 127.0.0.1:8769 |

Do not change these ports without checking for conflicts
with other services running on the host.

## 3. Subscription and Health Check

- M3U: http://router:8769/all.m3u
- Health: http://router:8769/health
- Diagnostics: http://router:8769/diag

## 4. Docker Configuration

- Image registry: ghcr.io
- Image repository: ghcr.io/1dok/ysp-tmx
- Target architecture: linux/arm64
- Deployment platform: Hlink H28K
- Persistent data directory: /app/data

## 5. Upstream Synchronization Policy

- The main branch tracks the upstream repository.
- Local deployment modifications belong to arm64-deploy.
- Review upstream changes before merging them into arm64-deploy.
- Preserve the local port configuration.
- Review changes to Python startup arguments and Node engine configuration.
- Do not automatically deploy newly built images to H28K.

## 6. Build and Release Policy

- GitHub Actions builds images only from arm64-deploy.
- Publish images to GHCR.
- Use version-specific image tags for deployment.
- Test the ARM64 image and playback stability before adopting a new version.
