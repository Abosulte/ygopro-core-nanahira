# 408 先攻抽卡补丁

本分支为 [408 合服](https://github.com/Abosulte/ygopro-ftd) 构建 ygopro-core-nanahira 的客户端产物。录像的决斗选项位 `0x200` 开启先攻首回合抽卡，其他规则和普通录像沿用各自内核行为。使用与客户端架构、内核家族相符的产物。

在 Actions 的 **Build nanahira FTD ygopro-core-nanahira** 页面下载成功运行的产物。默认分支 `ftd` 每六小时检查 GitHub 镜像的 master，变更时将源码同步到本分支并用同一提交构建。推送和手动运行均会构建。镜像落后或历史分叉时，工作流会保留原版本并报告错误。遇到补丁冲突时工作流报错，维护者需审查冲突并更新 `.ftd-upstream`。手动重新构建可重试临时故障。

当前源码基线见 `.ftd-upstream`。[GitHub 源码镜像](https://github.com/purerosefallen/ygopro-core/tree/master)。
