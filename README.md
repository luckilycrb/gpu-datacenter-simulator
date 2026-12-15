# GPU 智算中心 3D 动环监控模拟器

浏览器打开就能玩的 GPU 机房运维训练模拟器：3D 机房、真实命令排查、故障注入、自动评分。

**在线体验：https://luckilycrb.github.io/gpu-datacenter-simulator/**

离线版：下载仓库里的 `gpu-datacenter-simulator-latest.zip`，解压双击 `启动.bat`。

## 是什么

40 个机柜、320 个 GPU 节点的 3D 智算中心。注入一个故障，面板和日志只显示症状，根因要你用命令自己查出来——跟真实值班一样，不提前泄题。

## 功能

- **110 个故障场景**：GPU 掉卡、Xid 错误、ECC、NVLink 降级、液冷泄漏、内核 panic、BMC 挂死、光模块劣化……
- **29 条级联故障链**：一个根因引发连锁反应，按生产环境真实链路设计
- **真实命令终端**：`nvidia-smi`、`dcgmi`、`ipmitool`、`dmesg`、`journalctl`、`smartctl`、`ethtool` 等 50+ 命令，支持管道、grep、Tab 补齐，输出为英文原文
- **统一故障引擎**：所有命令和面板读同一份模拟状态，传感器、SEL、FRU、日志互相印证，不会出现数据对不上的假象
- **100 分过程评分**：现象、方向、命令、证据、根因、方案、验证逐步打分，乱重启、乱换件扣分
- **排障复盘**：做完生成 9 步完整排查思路，讲清每一步排除什么、决策点在哪
- **3D 拆解**：Blender 高模 2U GPU 服务器，点开节点看内部结构，黑机柜白节点，AI 向导陪练
- **终端可拖拽**：标题栏往上拉放大，长命令输出不被挡，高度自动记住

## 技术

单文件 HTML + Three.js，零后端，打开即用。服务器与向导模型用 Blender 建模导出 GLB。

## 作者

luck — 深圳，GPU 服务器运维方向在读学生。个人博客：https://luckilycrb.github.io/luck-portfolio/

觉得有用点个 Star ⭐，有反馈欢迎提 Issue。
