# 408 先攻抽卡补丁

本分支为 [408 合服](https://github.com/Abosulte/ygopro-ftd) 构建 ygopro-core-nanahira 的客户端产物。录像的决斗选项位 `0x200` 开启先攻首回合抽卡，`0x400` 会让内核在 `start_duel` 时通过宿主脚本读取器加载 `./expansions/script/special.lua`。没有该位时保持原流程。使用与客户端架构、内核家族相符的产物。

从同一次 Actions 运行下载 DLL 或 SO 与 `ftd-replay-rule`，将其中的 `special.lua` 放在客户端资源根目录的 `expansions/script/`。宿主必须将录像中的完整决斗选项传给核心，并支持读取这个相对路径。脚本缺失或无法执行时内核会报告错误并中止带此标记的对局启动。旧录像继续使用原有资源和规则。

在 Actions 的 **Build nanahira FTD ygopro-core-nanahira** 页面下载成功运行的产物。默认分支 `ftd` 每六小时检查 GitHub 镜像的 master，变更时将源码同步到本分支并用同一提交构建。推送和手动运行均会构建。镜像落后或历史分叉时，工作流会保留原版本并报告错误。遇到补丁冲突时工作流报错，维护者需审查冲突并更新 `.ftd-upstream`。手动重新构建可重试临时故障。

当前源码基线见 `.ftd-upstream`。[GitHub 源码镜像](https://github.com/purerosefallen/ygopro-core/tree/master)。

带 `0x400` 的录像也需要同一版本的卡库和脚本。nanahira 与 mycard 属于不同内核家族，当前 mycard 合服录像仍建议使用同版经典 YGOPro。
