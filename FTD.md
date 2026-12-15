# 408 先攻抽卡补丁

本分支为 [408 合服](https://github.com/Abosulte/ygopro-ftd) 构建 ygopro-core-nanahira 的客户端产物。录像的决斗选项位 `0x200` 开启先攻首回合抽卡，`0x400` 会让内核在 `start_duel` 时通过宿主脚本读取器加载 `./expansions/script/special.lua`。没有该位时保持原流程。使用与客户端架构、内核家族相符的产物。

从同一版本下载内核与 `ftd-replay-rule.zip`，将其中的 `special.lua` 放在客户端资源根目录的 `expansions/script/`。宿主必须将录像中的完整决斗选项传给核心，并支持读取这个相对路径。脚本缺失或无法执行时内核会报告错误并中止带此标记的对局启动。旧录像继续使用原有资源和规则。

## 下载与同步

[nanahira 独立内核 Releases](https://github.com/Abosulte/ygopro-core-nanahira/releases) 提供 `ocgcore-windows-ftd.zip`（x64）及 `ftd-replay-rule.zip`。`deps` 只供 Actions 使用。

上游为[purerosefallen/ygopro-core 的 master](https://github.com/purerosefallen/ygopro-core/tree/master)。`ftd` 保留 nanahira 的回放补丁，从合服同步 `special.lua`。nanahira 与 mycard 的 ABI 和回放行为可能不同。

[同步工作流](.github/workflows/sync-ftd.yml) 每六小时检查一次。有变化时创建或更新同一个 PR。请用 **Create a merge commit** 合并，保留上游历史。合并后 `master` 只快进到 [`.ftd-upstream`](.ftd-upstream) 对应的原始提交，`ftd` 保留本仓库的补丁和构建配置。历史分叉或补丁冲突时检查会报错，需人工处理。

[构建工作流](.github/workflows/build-ftd.yml) 在人工合并到 `ftd` 后构建并按提交发布。手动运行只构建当前 `ftd`，不会拉取待审核的变更。已发布的同一版本不会被覆盖。
