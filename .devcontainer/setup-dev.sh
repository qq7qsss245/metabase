#!/usr/bin/env bash
# 首次环境准备：安装前端依赖并构建驱动（若 postCreateCommand 未执行或失败时可手动运行）
set -e
cd "$(dirname "$0")/.."
echo ">>> yarn..."
yarn
echo ">>> ./bin/build-drivers.sh..."
./bin/build-drivers.sh
echo ">>> 环境就绪。执行 yarn dev 启动项目。"
