# 408 先攻抽卡补丁

本分支为 [408 合服](https://github.com/Abosulte/ygopro-ftd) 构建 ygopro-core-nanahira 的客户端产物。录像的决斗选项位 `0x8000` 开启先攻首回合抽卡，`0x4000` 会让内核在 `start_duel` 时通过宿主脚本读取器加载 `./expansions/script/special.lua`。没有该位时保持原流程。使用与客户端架构、内核家族相符的产物。

从同一版本下载内核和配套规则。MDPro3 下载 `MDPro3-FTD-Replay-Rule.ypk`，将整个文件放进 `MDPro3.exe` 同级的 `Expansions/`，然后重启客户端。使用散文件的客户端从 `ftd-replay-rule.zip` 解出 `special.lua`，放进客户端资源根目录的 `expansions/script/`。宿主必须把完整的录像选项传给内核。脚本缺失或无法执行时，内核会中止带封区标记的对局。

**录像版本**　升级前的 408 录像使用 `0x200` 和 `0x400`。新版不把这两个位解释为 408 房规，请用录制时的旧版补丁和资源回放。 [升级前的发布版](https://github.com/Abosulte/ygopro-core-nanahira/releases/tag/ftd-5f5e32197cfa) 可单独保留。4082 轮抽录像仅使用封区位，回放只装纯封区脚本，勿装服务端轮抽脚本。

## 下载与同步

[nanahira 独立内核 Releases](https://github.com/Abosulte/ygopro-core-nanahira/releases) 提供 `ocgcore-windows-ftd.zip`（x64）及 `ftd-replay-rule.zip`。`deps` 只供 Actions 使用。

上游为[purerosefallen/ygopro-core 的 master](https://github.com/purerosefallen/ygopro-core/tree/master)。`ftd` 保留 nanahira 的回放补丁，从合服同步 `special.lua`。nanahira 与 mycard 的 ABI 和回放行为可能不同。

[同步工作流](.github/workflows/sync-ftd.yml) 每天北京时间 03:37 检查一次，也可手动运行。Actions 摘要列出同步、镜像及 PR 结果，失败时附作业链接和步骤。有变化时创建或更新同一个 PR。请用 **Create a merge commit** 合并，保留上游历史。合并后 `master` 只快进到 [`.ftd-upstream`](.ftd-upstream) 对应的原始提交，`ftd` 保留本仓库的补丁和构建配置。历史分叉或补丁冲突时检查会报错，需人工处理。

[构建工作流](.github/workflows/build-ftd.yml) 在人工合并到 `ftd` 后构建并按提交发布。手动运行只构建当前 `ftd`，不会拉取待审核的变更。已发布的同一版本不会被覆盖。
