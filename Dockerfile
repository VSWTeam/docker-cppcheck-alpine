ARG ALPINE_VERSION=3.25
FROM alpine:${ALPINE_VERSION}

# 安裝最小化 cppcheck 與 bash（支援使用 #!/bin/bash 與 &> 重導向的 CI 腳本）
# 不設定 ENTRYPOINT，讓 GitLab CI 可直接執行 shell script 而無需覆寫 entrypoint
RUN apk add --no-cache \
        cppcheck \
        bash \
    && cppcheck --version
