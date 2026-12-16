# 408 YRP2 v1 测试构建

仅用于隔离测试。到本仓库 Actions 选择 test/yrp2-408 分支，下载对应提交的 Artifacts。此分支没有 Release 作业，不要合并测试工作流覆盖正式发布流程。

nanahira-yrp2-windows 为 x64 DLL。仅构建时应用 .ftd-server 钉住的 patches/nanahira-yrp2.patch 和 native/rules408.h。直接编译未打补丁的源文件仍是旧规则。仅在 ABI 匹配的客户端使用，跨内核随机效果未保证一致。

房规从八个原始种子字读取，官方选项照常传递。无标记时按普通局处理，遇校验有效但规则未知时停止。本测试不需要禁区脚本。旧 408 录像可能静默错播，须保留旧版程序、DLL、卡库和脚本。请先备份客户端并在副本中验证。

[测试指南](https://github.com/Abosulte/ygopro-ftd/blob/develop/docs/clients.md) · [服务器输入版本](.ftd-server)
