# Cppcheck Alpine Dockerfile

用於 GitLab CI（Linux Docker Runner）執行 C/C++ 靜態分析（`cppcheck`）的最小化 Alpine 映像。

## Base Docker Image

* [alpine:3.25](https://hub.docker.com/_/alpine/)（可透過 `--build-arg ALPINE_VERSION=...` 覆寫）

## 內建工具與設計

* **靜態分析**：`cppcheck`（Alpine 3.25 內含 `2.22.0`）
* **Shell 環境**：`bash`（相容 `#!/bin/bash` 與 `&>` 重導向語法）及 Alpine 內建 BusyBox 工具（`chmod`、`cat`、`wc`、`echo` 等）
* **無 `ENTRYPOINT`**：維持 Alpine 預設行為，GitLab CI 可直接執行 `./ci/ci-cppcheck.sh`，無需在 `.gitlab-ci.yml` 中覆寫 `entrypoint: [""]`
* **最小體積**：不包含 `python3`、`make`、`git`、`xsltproc`、`cppcheck-htmlreport` 等非必要套件

## 建置方式

```bash
docker build -t vswteam/cppcheck-alpine:2.22.0 .
```

指定 Alpine 版本：

```bash
docker build --build-arg ALPINE_VERSION=3.21 -t vswteam/cppcheck-alpine:2.14.2 .
```

## GitLab CI 使用範例

```yaml
cppcheck:
  stage: linter
  image: vswteam/cppcheck-alpine:2.22.0
  script:
    - chmod +x ./ci/ci-cppcheck.sh
    - ./ci/ci-cppcheck.sh
```
