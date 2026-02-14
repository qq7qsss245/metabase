# Metabase 开发容器

## 启动步骤（环境一条龙）

1. **用 Dev Container 打开项目**  
   - VS Code / Cursor：命令面板 (`Ctrl+Shift+P`) → **“Dev Containers: Reopen in Container”**  
   - 首次会拉镜像、建容器，并自动执行：`yarn`、`./bin/build-drivers.sh`（约 5–15 分钟，仅此一次）

2. **在容器内启动项目**  
   终端中执行：
   ```bash
   yarn dev
   ```
   会同时启动后端、前端、ClojureScript、static-viz。

3. **访问**  
   - 前端：<http://localhost:8088>  
   - 后端 API：<http://localhost:3000>

## 若自动环境准备未执行或失败

可手动执行一次：

```bash
yarn
./bin/build-drivers.sh
```

然后再执行 `yarn dev`。

## 需要与 Postgres 等容器在同一网络时

1. 宿主机先创建网络：`docker network create metabase-dev`
2. 在 `devcontainer.json` 中取消注释：`"runArgs": ["--network=metabase-dev"]`
3. 重新 Rebuild Container
