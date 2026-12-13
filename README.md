# GPU 智算中心 3D 动环监控 · v30（海绵宝宝向导换 Blender 高模）

在 v29 基础上，只换 AI 向导人物：v11 起的程序化方块海绵宝宝换成
Blender 高模（Gemini 4 Hydrogen 写建模脚本 build_guide_gemini.py，
本地 Blender 4.0.2 导出 assets/guide-spongebob.glb，427KB，17 部件，
23,394 三角面；与 GPT 版同题对比后 chen 选定 Gemini 版）。
圆润波浪海绵边、立体大眼睛/睫毛/腮红雀斑/门牙、红领带棕裤子、
条纹袜，右臂抬起挥手。GLB 本体高约 1.09m，场景为约 2 倍尺度
（机柜高 4.2），集成层按旧向导总高 1.71m 等比缩放约 1.57 倍、
脚底贴地；glTF Y-up 面向 +Z 与旧向导朝向一致，走路摆臂摆腿改由
GLB 的 ARM_L/ARM_R/LEG_L/LEG_R 节点（原点在肩/髋关节，鞋为腿
子节点）绕 X 轴摆动，浮动名牌「海绵宝宝 · AI 向导」保留。
GLB 加载失败或四肢节点缺失时自动保留旧程序化方块向导兜底，
不白屏。机柜/服务器模型、故障引擎、评分、连环反应不变；
v25.1 剧透补丁仍延期未捆绑。未上传 GitHub，等 chen 确认。

# GPU 智算中心 3D 动环监控 · v29（瘦身机柜+上半柜填充+黑柜白节点+退出拆解修复）

机柜换 GPT v4 瘦身版（build_gpu_rack_v4.py）：GLB 本体标准比例
0.78宽 x 1.15深 x 4.2高，56,064 三角面，29 节点，30 种材质，
SERVER_01..08/四门/CDU/PDU 命名保留，新增 STATIC_UPPER_RACK_MODULES
（上部交换机+空白挡板+通风挡板，上半柜不再空置，深色不刷白），
黑色细网孔 Alpha Mask 门、绿色 LED 透出。机房场景为约 2 倍尺度，
集成层非均匀缩放至场景包围盒 1.56宽 x 2.30深 x 4.2高：深度由
v28 的 2.82 瘦到 2.30，排间距 4.6 冷通道净宽约 1.78 -> 2.30；
柜外附加件（CDU 屏/U 位尺/PDU/状态灯/液冷歧管/地面光池/FPS 碰撞）
按新包围盒对齐。本地小修正（原稿留底 build_gpu_rack_v4.py.orig）：
image.pack 参数兼容 Blender 4.0.2、Auto Smooth 启用、材质槽索引
保存/恢复、倒角段数 2->1 与小圆柱/圆环/LED 球镶嵌降级（原稿
62,932 面超 6 万预算，修正后 56,064 面，未删部件）。

外观按 chen 2026-12-13 澄清定版：机柜保持黑色，服务器节点外表白色，
形成黑柜+白节点对比（白节点是有意设计，不是渲染 bug）。集成层
prepareRackPartGeometry 对 SERVER_01..08 本体克隆共用材质后刷白：
机箱喷漆钢 0xf0f2f5（金属度 0.15/粗糙度 0.48）、前面板工程塑料
0xe9edf1（0.08/0.55）、顶盖缎面钢 0xf4f6f8（0.2/0.42），拉丝铝饰条
压成浅银点缀；格栅/凹槽/标签/绿色 LED 保留深色与原色。机柜框架、
网孔柜门、侧板、CDU/PDU 不刷白，仍为黑色（非真金属材质金属度钳制
0.25，防环境反射把黑柜洗成银白）。节点正前方铭牌平面同步改白底
深色字。白节点逻辑在集成层，换机柜 GLB（含 GPT v4 瘦身版）仍生效。
另修复 v28 实机问题：点击退出拆解模式后视角卡住——focusParts 多材质
数组被当单材质 dispose 抛错，中断退出清理；改为逐材质 dispose，
退出后兜底恢复 controls.enabled。

# GPU 智算中心 3D 动环监控 · v28（黑色机柜升级）

在 v27 基础上，远景机柜换成 GPT 黑色机柜 v3 模型：黑色喷漆钢柜体、
16x80 密排圆孔 Alpha Mask 网孔门（透视服务器与绿色 LED）、门板加强筋、
8 台服务器前面板（NVMe/格栅/独立状态 LED）、CDU、PDU、液冷管路。
43,956 三角面，28 节点，30 种 PBR 材质。集成改动：新 GLB 已是 Y-up
去掉旧旋转；服务器分组包含节点自身；DOOR_FRONT/REAR 前后门识别；
多材质合批保留原始 PBR 与独立 LED 材质（故障 LED 红灯脉冲、识别青灯、
关机灭灯）；附加件（CDU 屏/U 位尺/PDU/状态灯/液冷歧管）按新柜深
2.82m 移位，排间距 4.6m 冷通道净宽约 1.78m。拆解高模、故障引擎、
评分、连环反应不变；v25.1 剧透补丁仍延期未捆绑。
本地小修正（原稿留底）：image.pack 参数兼容 Blender 4.0、倒角段数
2→1、Auto Smooth 无条件启用、文字分辨率 2、材质槽索引保存/恢复
（原稿 61,672 面超 6 万预算，修正后 43,956 面）。

# GPU 智算中心 3D 动环监控 · v27（建模细节第一批：导风罩/线缆/后面板/标签）

在 v26 基础上，高模服务器升级到 GPT v6 脚本：新增半透明导风罩
（四风道、边框卡扣）、贴边线缆走线（GPU 供电/风扇/前面板/NVMe/
网卡线束带扎带连接器）、后面板接口条（电源/光口/管理口/USB/UID/
通风/铭牌）、标签铭牌（资产/型号/功率/警示/条码几何）。85,703 三角面，
346 节点，42 种材质，10 个 faultKey 不变。Three.js 侧半透明材质保留
transparent、关 depthWrite、renderOrder 后绘。远景机柜、故障引擎、
评分、连环反应不变；v25.1 剧透补丁仍延期未捆绑。
本地小修正（原稿留底）：Auto Smooth 无条件启用（原稿 696 警告→0）、
倒角面数阈值 220→80（原稿 100,855 面超 9 万预算，修正后 85,703 面，
未删任何细节部件，仅密集批次不加倒角）。

# GPU 智算中心 3D 动环监控 · v26（Blender 高模服务器 · 建模真实化第三批）

在 v25 基础上，只做建模升级：选中服务器进入拆解/工作台时，部件换成
Blender 高精度模型；远景 40 机柜 / 320 节点、故障引擎、训练评分、
连环反应全部不变。v25.1 连环剧透补丁仍按 chen 决定延期，未捆绑本版。

## v26 改了什么

- 新增 `assets/gpu-server-hires.glb`（约 4.9MB，87,739 三角面，305 节点，
  37 种 PBR 材质）：通用 2U GPU 服务器，0.44×0.088×0.80m，标准 glTF
  Y-up，前面板朝 +Z。部件独立建模并按 `partId__faultKey` 命名：
  上盖（折边/加强筋/冲孔/螺丝/铭牌）、前面板（格栅/按钮/LED/USB）、
  空间重构的双 CPU 主板（深绿 PCB 高于机箱托盘、加粗白色丝印、双 CPU
  铝鳍片散热器、VRM 成排/银顶电容/MOSFET/电感/电阻排/BMC·PHY·时钟·
  PMIC 芯片/晶振/连接器/DIMM 槽卡扣/PCIe 槽）、4× SXM GPU
  （鳍片不全覆盖，露深色主封装/浅灰蓝 HBM 块/铜均热板/背板/底部
  连接器）、8× DIMM（双面颗粒/金手指/定位缺口/PMIC）、4× 风扇
  （弧形叶片/轮毂/格栅/把手，叶轮独立旋转且随风扇故障停转）、
  4× NVMe 托架、2× PSU（AC 接口/风扇格栅/盲插/铭牌）、双光口 NIC、
  NVLink 桥与电源线束。关键边缘带 Bevel 倒角与 Weighted Normal。
- 建模脚本来源：由 GPT（ChatGPT 免费版）编写 Blender bpy 脚本，本地
  Blender 4.0.2 运行导出。本地只做了小修正并记录在案：文字标签曲线
  分辨率与倒角段数（原稿 v1 436,200 面 / 20MB、v2 496,772 面 / 24MB）、
  微小触点阵列跳过倒角、Auto Smooth、导出改标准 Y-up（原稿 Z-up 会让
  模型在查看器里竖立）。v3 脚本本地小修正：补回 PSU 段未定义的
  `rear_y`、倒角面数阈值 220→140（原稿实测 91,919 面超 9 万预算，
  修正后 89,279 面 / 4.9MB）、倒角/加权法线启用 Auto Smooth。
  GPT v4 脚本（主板/CPU/GPU 细节空间重构）本地小修正：补回 PSU 段
  未定义的 `rear_y`、批次与线缆对象无条件启用 Auto Smooth（原稿
  78+29 条警告，修正后 0 警告，82,755 面 / 4.6MB）。最终模型为 GPT
  v5 脚本（主板晶体管密度：VRM/电容/MOSFET/电感/电阻排/芯片区/
  连接器、PCB 压深、丝印加粗、第二 CPU 避遮挡、前面板格栅加深、
  `rear_y` 已修），本地小修正：批次与线缆对象无条件启用 Auto Smooth
  （原稿 735 条警告，修正后 0 警告，87,739 面 / 4.9MB）。
  建模逻辑本身未重写。拆解时上盖爆炸偏移为上移+侧移，不挡主板区。
- 集成：高模 GLB 后台懒加载一次作模板；拆解时按 faultKey 克隆 10 组
  部件替代合批几何+贴板+程序化内部件，标签/爆炸偏移/工作台上台/
  部件列表/故障徽标保持原行为；材质按拆解会话克隆，工作台淡化不污染
  模板，退出时释放克隆材质、几何与模板共享不释放。GLB 加载失败或未
  就绪时自动回退 v25 拆解路径，不白屏。
- 已知限制：高模是通用 2U 布局，非某一 OEM 机型一比一；GPU 为 SXM
  形态（无 PCIe 金手指，底部连接器+触点阵列）；部件数量（4 GPU /
  4 风扇）与面板规格文字（8 GPU / 10 风扇）不完全一致，规格仍以面板
  数据为准；远景节点外观不变；本版未做真实浏览器渲染验证（云浏览器
  不能开本地回环），以 Blender 渲染图+桩测试验证，实机效果待 chen 确认。

---

# GPU 智算中心 3D 动环监控 · v25（GPT 审计修复 + 逐场景复盘 + 单故障连环反应）

在 v24 基础上，按 chen 2026-12-11「写完一起修改了」的决定，一版完成四部分：
GPT 独立审计新发现 G1–G8 修复、panic 复盘/评分修复、103 场景逐场景复盘、
29 条单故障连环反应。v24 全部功能保留。终端输出全英文，面板/工单/报告中文；
故障模拟期间面板/日志/告警/工单标题只露症状，根因靠排查命令查出来。

## v25 改了什么

### A. GPT 审计 G1–G8 修复
- G1 盲测答案泄露四条路径全堵：历史故障列表/故障时间线盲测未诊断时只显示
  症状级文本；SEL 按 obs 等级给症状级线索（clue）而非全文，盲测未诊断强制
  clue；盲测答错只提示错误、不再给出含答案的复盘，可继续排查重提；告警中心、
  活动故障、故障部位、locate 同步加盲测守卫。
- G2 gpu-driver + gpu-unrecognized 双故障：nvidia-smi 分支顺序改为未识别优先，
  不再声称 lspci 能枚举；维修验证双向互查 unrecognized/driverFail/dropped。
- G3 PSU/风扇多故障：powerState 扫活动记录收集多值，传感器与面板如实显示
  两个 PSU/风扇同时故障。
- G4 mem-chan 组合预设：维修验证区分同插槽其他活动故障，组合可逐项修通关单。
- G5 bmc-down 复盘：失联期间不要求读 BMC 数据，改用 Linux 侧证据（ping BMC、
  dmesg ipmi 线索、主机侧 sensors），区分「已验证不可达」与「读到数据」。
- G6 工单与评分共用同一份 200 条命令历史，工单阶段单调不退回。
- G7 收集证据阶段只认有效证据组命令，date/help 不算。
- G8 初级模式组合故障先校验再提示，提示与实际注入一致。

### B. panic 修复 + M28/M29
- panic 复盘专属九步：重启前全 BMC 命令（ping BMC、chassis power status、
  SEL、sensor、SOL 只读看崩溃现场），power cycle 后才查 journalctl -b -1/dmesg；
  评分定位/部件映射加 panic 键（ipmitool 系），方案判断不要求 ps/top。
- 盲测 fan/diskfull/oom/ib 评分映射接 REVIEW_CATEGORY_MAP（M28）；
  workflowSteps 与评分共用同一份映射，PCIe 工单阶段可完成（M29）。

### C. 103 场景逐场景复盘
- 每个故障场景有自己的根因判定（why）、九步排查（每步命令顺序与解释按场景
  定制，写清看什么、区分什么、分叉点）与维修说明（repair）；面板工单卡片与
  下载报告 [完整排障思路] 两处都渲染。盲测只有类别时保留类别回退，panic 用
  专属九步。复盘预期已按 v25 实际行为逐条实跑核对（103 场景 × 三档难度）。

### D. 单故障连环反应（29 条全落地）
- 架构：FaultEngine.cascadeState 纯派生 + CASCADE_RULES 配置；每条记录的模拟
  时钟（注入中心可开连环反应、选 1x/5x/10x 倍速）；stage 事件关联原工单、
  不建新工单不增加活动故障数；维修后 recovering 冷却消退，冷却完成自动验证；
  obs 三级 + selLevel；面板/告警/工单标题/SEL clue 不剧透根因，验证/关单后
  才揭晓；连锁记录评分改因果识别 100 分表（现象5/方向10/命令10/证据15/
  根因20/因果链识别15/方案10/恢复验证15），非连锁保持旧 7 项，盲测上限 90；
  复盘展示传播链、误判点与有序排查思路；持久化升 version 2（同 key 迁移，
  旧存档自动升级）。
- 29 条：disk-slow→GPU 空转、cdu-fault→热降频、mem-ce-burst→UE→DIMM 下线
  →OOM、net-optic-degraded、pcie-unstable、psu1-fail→限功率、disk-log-growth、
  fan-multi、gpu-vram-oom、disk-rw、disk-smart、net-unstable、host-mem-leak、
  gpu-driver、bmc-hang（风扇策略 stale-low）、psu-input、gpu-ecc-sbe、
  nvlink-degrade、air-block、mem-freq、liquid-leak、psu-overtemp、disk-media、
  net-roce、gpu-xid、bmc-sel-full、kernel-panic（引擎版）、ntp-source-bad、
  gpu-power-limit。
- 新增根因场景 7 个（引擎场景 103→110）：net-optic-degraded、nvlink-degrade、
  liquid-leak、bmc-sel-full、host-mem-leak、kernel-panic、ntp-source-bad
  （后三者归新增 system 类别）。新场景无逐场景九步复盘，靠连锁复盘 + 类别
  回退（kernel-panic 走 panic 九步）。
- 新增/补齐命令：ethtool -m 光模块诊断、nvidia-smi nvlink -s、
  nvidia-smi -q -d MEMORY、chronyc、timedatectl、findmnt、mdadm --detail、
  journalctl -b -1 / --disk-usage、通用 systemctl status、ipmitool sel info
  状态化等，全部接统一状态层，help/Tab 补齐同步。

### 验证
- Node 桩断言：A/B 82 + C 4643 + D 2097 全过（连锁每条五时点核对 shell、
  BMC/SEL、面板、工单、评分、复盘一致性与防剧透）；v24 回归 175 + 24 改路径
  跑在 v25 上全过。模块 JS 语法、本地 HTTP 200 通过。未做浏览器实机渲染验证。
- GLB、纹理、.bat 与 v24 字节一致，未改动。

---

# GPU 智算中心 3D 动环监控 · v24（审计 HIGH 全修）

在 v23（终端全英文）基础上，只修 2026-12-11 全模拟器逻辑矛盾审计里的
22 条 HIGH 问题（H1–H22）。v23 全部功能保留；MEDIUM（31 条）与 LOW
（10 条）未动，等 chen 决定。审计全文见 workspace/simulator-v23-logic-audit.md。

## v24 改了什么

- GPU 未识别全家桶（H1–H4）：`gpuState.unrecognized` 并入 `pcie.unrecognized`，
  `nvidia-smi`（基础 + 全部子命令）、DCGM、`lspci`（含 -tv）、面板 GPU 状态行
  同读这一个判断；`nvidia-smi` 的未识别检查移到子命令分发之前；面板 GPU 状
  态增加“未识别”分支。
- obs 门控三处漏（H5/H21/H22）：SEL 回退、`dmesg`/`journalctl` 回退只给“没有
  任何引擎记录也没有注入事件”的旧版直接注入用；面板故障日志过 `obsText` 门控
  （none 不写、clue 写线索）；`sel: false` 的故障不再凭空出现 Xid 79 SEL 事件。
- 磁盘/内存（H6–H14）：掉盘时 `lsblk`/`df`/`mount`/`smartctl`/`nvme`/`iostat`
  按掉线设备去掉对应行；单个 UE 不再让 `free` 报近耗尽（只涨 1GiB）；OOM 时
  `ps`/`top` 出现失控进程 pid 4242（RSS 约 1000GiB），`top` 总量从 `memoryStats`
  派生；`df` 加 `logGrowth` 分支（3.3T/94%，与 `du` 一致）；`capErr` 进 `df`
  和 `smartctl`（1.8T）；NVMe 控制器挂掉时 `nvme list` 报错、`smart-log` 的
  `num_err_log_entries` 为 128、`iostat` 的 nvme0n1 行归零；面板磁盘行覆盖
  15 种磁盘状态、内存行覆盖 13 种内存状态并给具体标签；`mem-mce`/`mem-ctrl`
  按控制器级处理，验证时 location 不是 DIMM 槽位跳过容量检查。
- 网络/BMC/散热（H15–H20）：`ping` BMC 管理地址按 `bmcState` 失败/超时/显示
  约 3200ms；`rdmaFault` 时 IB 工具报端口 ACTIVE 另加 QP 错误警告；`opticFault`
  时 `ping`/`mtr` 失败且 `ip -s link` 计数器清零；网络故障位置（eth0/ib0）带进
  `netState.ifaces`，`ip`/`ping`/`mtr`/`ethtool`/`ibstat` 只对注入的接口应用
  标志；CDU 故障时 `coolantFlow` 置 0、温度 32°C，`sensorRows` 加 CDU 行，3D
  CDU 屏按液冷状态显示 PUMP FAULT / LOW FLOW；`liquidInsufficient` 映射成
  流量 2.1 L/min。
- 顺带：`resolveIpmi` 里 bmc.down 的报错改成英文（v23“终端全英文”要求的漏网，
  其余 BMC 报错已是英文）。
- 补丁（v20 公开链接实测两个小缺陷，也并进 v24）：生成报告关单后，维修工单
  状态栏与故障时间线同步刷新为“已闭环”（之前停在“待验收”）；报告先关单再
  生成文本，[处理结果] 写明工单编号与闭环状态，[故障根因分析] 按模式区分
  “故障诊断结果”（引擎注入）与“盲测诊断结果”（盲测）；报告里的验证分因此
  是最终分 100/100。面板上已关闭工单的文案统一为“已闭环”。
- 没改的地方：MEDIUM/LOW、评分逻辑、故障库、Tab 补齐、复盘内容（v24 的行为
  变化见 workspace/simulator-v24-observable-changes.md，供 v25 组装复盘时核对）。
- 验证：Node 桩断言（每条 HIGH 至少一条行为级断言）+ 终端英文回归断言 +
  v21/v22/v23 断言回归；模块 JS 语法通过；本地 HTTP 200。

# GPU 智算中心 3D 动环监控 · v23（终端全英文）

在 v22（评分记录不丢 + 报告逐单闭环）基础上，只改终端输出的语言。
v22 全部功能保留。

## v23 改了什么

- 要求（chen 在 2026-12-11 01:24 指出）：终端里那句中文提示不要。
  规则定为：终端输出全英文，像真实 Linux 终端；右侧面板、工单、下载的
  故障报告保持中文。
- 改动（约 180 处）：
  - 命令输出的提示行全改英文：驱动未加载那句改成 Driver not loaded
    (RmInitAdapter failed), but lspci still enumerates the GPU — this is a
    driver issue, not a dropped / unrecognized device；lsmod 的两句、GPU 未识
    别、磁盘/内存/网络/IB/RoCE/SSD/BMC 的 [WARN]/[ERROR] 提示、恢复验证的
    [VERIFY] PASS 文案、lsusb 的 BMC virtual media，全部改英文。
  - 模拟器自己的终端消息全改英文：故障注入/解除/维修/验证/闭环、巡检、
    盲测诊断与评分、难度切换、处理方案记录、硬件替换、第一人称/拆解模式
    提示、终端横幅与 help、Tab 补齐提示、操作建议。
  - 盲测 [SCORE] 行改英文（计分项按 key 取英文名，扣分按中文标签查英文）。
- 没改的地方：故障名称（如 GPU Xid 错误（掉卡））仍是中文——那是工单、
  面板和报告共用的名称，改了就对不上了；面板、工单卡片、下载报告全文
  保持中文。
- 验证：终端英文断言通过（终端输出里除故障名称外无中文，关键英文串齐
  全，界面与报告中文完整）；v21 的 11 项驱动/掉卡分离断言与 v22 的持久
  化+逐单闭环断言在 v23 上仍全过；模块 JS 语法通过；本地 HTTP 200；
  公开链接实机验证（见发布记录）。

# GPU 智算中心 3D 动环监控 · v22（评分记录不丢 + 报告逐单闭环）

在 v21（驱动异常与掉卡证据分离）基础上，修两个验收相关的问题。
v21 全部功能保留。

## v22 改了什么

- 问题一（chen 在 2026-12-11 01:17 指出）：两张工单 F-001（GPU Xid 掉卡）、F-002
  （SMART 健康告警）都已验证通过，但训练评分只有 5/100、0/100，九步里
  收集证据 / 多命令交叉验证 / 根因分析明明打了 ✓，评分却全是 0。
  根因：持久化只存了最近 12 条命令历史（工单阶段打勾用），没存训练命令
  日志（评分用）。刷新页面后阶段 ✓ 还在、评分用的记录丢了，评分归零，
  扣分项也跟着误触发。chen 排查时其实跑过命令，证据是刷新丢的，不是没跑。
- 修复一：训练命令日志和命令历史一起持久化到 localStorage；恢复时优先用
  保存的完整日志。v20/v21 存的旧快照里没有训练日志，恢复时用已保存的
  最近 12 条命令历史重建（ok 按输出里有没有 command not found 算，和写
  入时同一规则），刷新前跑过的排查命令能找回一部分，评分不再归零。
  注意：重建最多找回最近 12 条；如果当时跑了超过 12 条命令，更早的找不回。
  这一轮两单的根因分（维修前跑部件专查命令）若在找回的 12 条里就能恢复，
  不在就只能下一轮再拿。
- 问题二：同一台服务器先后修了两个故障、两单都待验收时，点一次「生成故障
  处理报告」只能关掉报告关联的那一单，另一单永远关不掉。
- 修复二：生成报告先关报告关联的那单；如果它已关（或报告没关联到具体故
  障），再按顺序关最早的一单已验证未闭环工单。两单要点两次报告，逐单闭环。
- 验证：v22 桩断言通过（持久化三处齐全、旧快照重建 6 条命令且 ok 判定正确、
  已有完整日志不被覆盖、两单点两次报告逐单关闭）；v21 的 11 项驱动/掉卡
  分离断言在 v22 上仍全过；模块 JS 语法通过；本地 HTTP 200；公开链接实机
  验证（见发布记录）。

# GPU 智算中心 3D 动环监控 · v21（驱动异常与掉卡的证据分离）

在 v20（完成复盘）基础上，只修一个诊断逻辑矛盾：GPU 驱动异常被当成掉卡。
v20 全部功能保留。

## v21 改了什么

- 矛盾（chen 在 2026-12-11 01:09 指出）：注入【GPU 驱动异常】后，证据是
  `lspci -vv` 报 device not enumerated、`nvidia-smi` 报无设备，BMC SEL 却是
  GPU Driver Initialization Failed，报告结论写【GPU 驱动异常】。三处对不上：
  驱动异常的前提是 lspci 能识别到 GPU 硬件、只是驱动加载失败；PCI 枚举失败
  属于底层链路 / 硬件识别层面问题，不是驱动软件故障。
- 根因（`FaultEngine.gpuState` 一行）：`dropped` 的推导里写了
  `!!fx.dropped || !!fx.driverFail`，把驱动失败也算成掉卡。此后所有读
  `gpu.dropped` 的地方都跟着错：lspci / lspci -vv 报未枚举、nvidia-smi 报
  No devices were found、DCGM 报 Xid 79 找不到卡、面板 GPU 状态写“掉卡”。
- 修复：
  - `dropped` 改为只由 `fx.dropped`（真掉卡）和盲测 legacy 决定，驱动失败不再算掉卡。
  - `nvidia-smi`（base / -l / pmon / dmon / -q / --query-gpu / topo 都走同一分发口）
    加驱动分支：驱动未加载时只报 `NVIDIA-SMI has failed because it couldn't
    communicate with the NVIDIA driver`，不报 No devices were found，并提示
    lspci 仍可枚举到设备；真掉卡时仍报 No devices were found。
  - `dcgmi diag` 加驱动分支：`GPU 0: Failed - Driver not loaded (RmInitAdapter failed)`，
    不再是 Xid 79 / 未枚举。
  - 面板实时硬件状态 GPU 一行：驱动异常时显示“驱动异常”，不再显示“掉卡”。
  - `lsmod` 提示拆成两句：驱动异常（lspci 仍可看到设备）与设备未识别（lspci 看不到设备）。
  - 维修验证、SEL、dmesg（RmInitAdapter failed）、systemctl 用的本来就是 fx 原始标志，
    不受影响，不用改。
- 验证：11 项 Node 桩断言通过（驱动-only 时 dropped 为 false、掉卡时 true、未识别时
  dropped 为 false、盲测 legacy 掉卡行为保留、各分支存在且顺序正确）；模块 JS 语法通过；
  本地 HTTP 200；公开链接实机验证（见发布记录）。

# GPU 智算中心 3D 动环监控 · v20（排障复盘）

在 v19（设备详情面板可滚动）基础上，只加排障完成后的自动复盘。
v19 全部功能保留；不改 TrainingScore 计分逻辑，不改 FaultEngine，
不改任何已有行为。

## v20 改了什么

- 每次排障完成都自动出一份「完整排障思路」，两种完成都覆盖：
  (a) 故障注入中心注入的故障走完维修、验证、关单（工单关闭）之后；
  (b) 盲测诊断提交之后（答对、答错都出复盘）。
- 两处都能看到复盘：
  (1) 可下载的故障处理报告里新增 `[完整排障思路]` 章节；
  (2) 右侧设备详情面板里直接可见——引擎注入故障的复盘在已闭环的
  工单卡片内，盲测的复盘在面板新增的「排障复盘」区块里，不用下
  载报告也能看到。
- 复盘内容（四部分）：
  - 标准排障思路：按故障类别给九步标准流程（现象确认 → 定位 →
    传感器/BMC 交叉验证 → 部件专查 → 业务影响确认 → 处理方案选择 →
    维修 → 验证 → 关单/报告），每步带可直接照抄的命令。命令全部
    来自 TrainingScore 已有的映射（locatingCmdsFor、componentCmdsFor、
    evidenceGroups 四组证据），只把关键词展开成完整命令，不另编命令；
    命令形态与终端实际支持的用法逐项核对过。
  - 我实际跑过的命令：本次故障注入后在终端跑过的命令清单，带时间与
    成功/失败标记（失败的标「命令无效」）。
  - 本次得分明细：7 项逐项得分/满分（现象 10 / 方向 15 / 命令 15 /
    证据 20 / 根因 20 / 方案 10 / 验证 10）加扣分项及扣分原因。
  - 下次注意：按丢分项和扣分项给一句话建议（例如“证据只凑了 2 组，
    缺业务组，补一条 ps aux”）。盲测模式注明最高 90 分（恢复验证
    10 分不计入，不是 bug）。
- 复盘只在本次页面会话内暂存：新故障注入、修复/重置、全局重置模拟
  状态时旧复盘清掉；报告文件是 durable 记录。
- 验证：模块 JS 语法通过；复盘区块 id 全文档唯一；本地 HTTP 200；
  另用 Node 桩测试核对复盘生成逻辑（九步命令均在计分映射内、盲测
  90 分上限、丢分建议与扣分原因对应）。

# GPU 智算中心 3D 动环监控 · v19（设备详情面板可滚动）

在 v18（Tab 命令补齐）基础上，只修设备详情面板拉不动的问题。
v18 全部功能保留。

## v19 改了什么

- 根因：设备详情面板里只有上半部分（设备字段、实时状态、历史、诊断、热状态、
  工单、时间线、维护台账）在可滚动的 `.detail-scroll` 容器里；备件库存、
  故障注入中心、告警中心、维修工单、部件更换五个区块是面板的直接子元素，
  排在滚动容器之后。面板本身固定高度且 `overflow: hidden`，这五个区块一旦
  超出面板高度就被裁掉，滚轮和触摸都够不着——所以底部的「模拟维修并验证」、
  「修复 / 重置」等按钮露一半，拉不下来。
- 修复：把备件库存、故障注入中心、告警中心、维修工单、部件更换五个区块
  全部移进 `.detail-scroll` 容器内，整个面板只剩一个滚动容器；再给滚动
  容器加 `overscroll-behavior: contain`，滚动时不牵连背后的 3D 画布。
  只改 HTML 结构与一行 CSS，不改任何 JS 逻辑与故障状态。
- 浏览器标签标题由 v7 改为 v19，方便对照版本（之前标题自 v7 后一直没更新，
  不能用来判断实际版本）。
- 验证：模块 JS 语法通过；五个区块的 id 全文档唯一；结构解析确认五个区块
  的父级均为 `.detail-scroll`；本地 HTTP 200；公开链接实机验证面板可滚动
  到底（见发布记录）。

# GPU 智算中心 3D 动环监控 · v18（Tab 命令补齐）

在 v17（L3 诊断真实性升级）基础上，只加终端 Tab 命令补齐一个功能。
v17 全部功能保留。

## v18 改了什么

- 终端输入框按 Tab 补齐当前正在输入的词：`hel` → `help `、`ipm` → `ipmitool `、
  `nvi` → `nvidia-smi `；唯一匹配直接补全（词后加一个空格，方便继续输参数）。
  注意 `he` 不是唯一匹配（`head` 也以 `he` 开头），按真实 shell 行为会列出
  head / help 两个候选，`hel` 再按 Tab 才是 `help `。
- 多个匹配时先补齐公共前缀（例如 `n` → `nv`）；公共前缀无法再延伸时在终端
  输出里列出所有候选（例如 `s` 列出 sensors / smartctl / ss / sort / systemctl），
  不静默无反应。
- 第二词补齐：`ipmitool s` 在 sensor / sdr / sel 之间补齐或列出，第三词继续补
  动词（`ipmitool sensor ` → get / list）；`cat /proc/m` → `/proc/meminfo `，
  `cat /sys/devices/system/edac/mc/mc0/c` 列出 ce_count / ue_count。
- 候选集从真实命令表派生：命令名与 execSimple 的 case、hostOnly 特殊命令一致，
  ipmitool 子命令与动词与 resolveIpmi 一致，cat 路径与 linesCat 支持的文件一致
  （桩测试逐项核对，防脱节）。
- Tab 键 preventDefault，不会让焦点跳出输入框；补齐后光标停在词尾；补齐不改变
  已输入的其他内容，不触发命令执行；空输入或光标不在词尾时按 Tab 不做任何事。
- BMC 模式下同样可用（补齐 ipmitool 子命令）；无会话时也可以补齐 help、clear 等
  本机命令。
- 欢迎语与 help 输出里加了提示：`Press Tab to auto-complete a command.（按 Tab 补齐命令）`。

# GPU 智算中心 3D 动环监控 · v17 L3 级生产环境训练版

在 v16（故障状态机与数据联动）基础上，故障诊断真实性全面升级。
v16 全部功能保留，五种分离状态、持久化、115 项桩测试行为不回归。

## v17 改了什么

### 核心原则

故障引擎知道根因，但运维人员不知道根因。运维人员必须通过执行命令、
分析数据、交叉验证，逐步找到真正的故障原因。dmesg 不再是万能答案。

### 可观测性重构（最重要）

- 每个故障场景加 `obs` 配置（三级：`full` 明确行 / `clue` 症状线索行 /
  `none` 不产生日志），类别给默认值、场景可覆盖；另有 SEL、传感器、
  硬件状态、业务影响、告警延迟、间歇、历史记录等维度。
  类别默认：内存/磁盘/温度 dmesg full；GPU/PCIe/网络/风扇电源液冷
  dmesg clue；BMC dmesg none、SEL 默认关闭。
- `dmesgLines` / `journalLines` / `selEntries` 全部查 obs 再决定输出：
  风扇停转的 dmesg 只有“cooling capacity reduced, check sensors…”
  线索行，不写故障名、不写位置；BMC 失联时 dmesg 不产生内核行，
  只有 journal 线索行；GPU ECC 只有“check nvidia-smi -q -d ECC”
  线索行。
- 例外按真实硬件逻辑保留明确行，不是随机删日志：GPU Xid 79
  “fallen off the bus”是驱动真实会记的内核日志，保留 full；
  PCIe AER Correctable 是内核真实会记的错误，保留 full；
  内存 CE/UE 的 EDAC 行、磁盘满的 ext4 行同理。
- 难度实际影响可观测性：同一故障，初级升一级（clue→full，给明确行
  + 命令提示）、中级不变、高级降一级（clue→none，dmesg 完全看不到，
  必须走 sensors / BMC / nvidia-smi 交叉验证）。传感器数值不受难度影响。
- 温度随散热条件和负载渐变：风扇停转/风道堵塞后，CPU/GPU 温度按注入后
  分钟数在 10 分钟内逐步升高（风扇数加权，CPU 最高 96°C、GPU 最高
  97°C），降频只在温度越阈值时触发，不再瞬间变异常。

### 故障库扩充：54 种 → 103 种（新增 49 种）

- GPU +9：gpu-ecc-sbe（Single Bit ECC）、gpu-ecc-ue（Double Bit ECC）、
  gpu-power-limit（功率限制）、gpu-vram-oom（显存不足）、gpu-cuda-fail
  （CUDA 初始化失败）、gpu-proc-stalled（计算进程卡死）、gpu-task-exit
  （计算任务异常退出）、gpu-perf-drop（性能异常下降）、gpu-unrecognized
  （无法识别 / Fallen Off Bus）。
- PCIe（新类别）+9：pcie-speed（链路降速）、pcie-width（降宽）、
  pcie-aer-corr / pcie-aer-uncorr（AER 可纠正/不可纠正）、pcie-replay
  （Replay 异常）、pcie-unrecog（设备无法识别）、pcie-gpu-comm
  （GPU PCIe 通信异常）、pcie-unstable（连接不稳定）、pcie-switch
  （Switch 异常）。故障注入中心新增 PCIe 页签。
- 内存 +5：mem-drop（DIMM 脱落）、mem-chan-degraded（通道降级）、
  mem-freq（频率下降）、mem-train-fail（训练失败）、mem-ctrl
  （内存控制器异常）。
- 风扇/电源/液冷 +8：fan-low（转速过低）、fan-ctrl（控制器异常）、
  fan-power（供电异常）、air-block（风道堵塞）、psu-output-volt
  （输出电压异常）、psu-power-abn（输出功率异常）、psu-overtemp
  （模块过温）、psu-offline（PSU 掉线）。
- 磁盘 +6：disk-inode（inode 耗尽）、disk-readonly（只读）、disk-life
  （寿命告警）、disk-raid-rebuild（RAID 重建）、disk-fs-corrupt
  （文件系统损坏）、disk-log-growth（日志持续增长）。
- 网络 +7：net-crc（CRC 错误）、net-rdma（RDMA 异常）、net-roce
  （RoCE 拥塞）、net-ib（InfiniBand 链路异常）、net-mtu（MTU 不一致）、
  net-cx（ConnectX 异常）、net-multi（多节点通信失败）。
- BMC +5：bmc-lan（LAN 配置异常）、bmc-sel-fault（SEL 告警）、
  bmc-sensor-fail（传感器读取失败）、bmc-fru（FRU 异常）、bmc-restart
  （控制器重启）。
- 状态引擎全部接线：新增 `pcieState`；`memState` 支持通道降级/训练失败/
  控制器异常/频率下降；`thermalState` 渐变升温；`powerState`、`diskState`、
  `netState`、`bmcState`、`gpuState`、`impactState` 均已扩展；
  `runRepairVerification` 为全部新故障补了验证项。

### 复杂故障机制

- 多故障组合（故障注入中心新增 4 组按钮，分别注入、分别验证）：
  风扇停转 + GPU 温度升高、ECC + 性能下降、磁盘满 + 日志增长、
  内存通道降级 + 容量减少。
- 故障与现象不一致（4 种已实现）：GPU 利用率 0% 但 GPU 正常、真正原因是
  训练进程卡死（`ps` 显示 D 状态进程，nvidia-smi 明确提示“查进程不是
  查 GPU”）；GPU 温度正常但因功率限制降频（38°C + SW Power Cap）；
  内存 CE 增长但尚未出现 UE；PCIe 当前链路正常但历史日志有 AER 错误。
- 故障设备自动定位：故障注入中心新增“定位故障设备”按钮，选中第一个
  有活动故障的服务器。
- 延迟告警：场景可配 `delaySec`，SEL 事件按延迟产生；历史告警：硬件已
  恢复但 SEL 保留历史；间歇性故障模式已扩到更多场景。

### 九阶段生产诊断流程（v16 的 8 阶段 → 9 阶段）

发现（只展示现象，不展示根因）→ 判断故障类型 → 收集证据 →
交叉验证（至少两个相互独立的数据源）→ 根因分析 → 制定处理方案 →
故障处理 → 验证恢复 → 故障闭环。工单卡片新增处理方案选择器
（停止业务并迁移任务 / 申请维护窗口 / 直接维修 / 联系硬件厂商）
与记录按钮，方案记入历史事件；九阶段从终端命令历史和工单真实状态派生。

### 命令模拟引擎（新增 12 个命令）

- 新增：`du`、`ps`、`vmstat`、`systemctl`、`lsmod`、`lsusb`、`blkid`、
  `mount`、`ibstat`、`ibv_devinfo`、`rdma`、`htop`，输出全部由当前服务器
  状态生成（例如 `ps` 里卡死进程为 D 状态、`du` 里日志增长时 /var/log
  2.8T、`mount` 只读时显示 ro、`ibstat` 读 netState）。
  `ibstat` / `ibv_devinfo` / `rdma` 只在有 IB 的服务器上可用
  （本模拟器网卡为 ConnectX-7 2×200G，可用）。
- 完善参数解析：`nvidia-smi -l` / `pmon` / `dmon` /
  `--query-gpu`（支持 name / temperature / utilization / power /
  memory / clocks / throttle reasons / ECC 计数 / pcie link 等字段，
  支持 `--format=csv` 与 noheader）；`lspci -nn` / `-vv` / `-tv`；
  `df -h` / `-i`（区分容量耗尽与 inode 耗尽）；`du -xhd1 /`；
  `smartctl -a`（寿命告警 Media Wearout 8%）；`iostat -xz 1`；
  `ipmitool sel/sensor/sdr/fru/mc/lan/chassis` 全套（BMC 子故障：
  传感器读取失败时 sensor/sdr 报错、SEL 故障时 sel 报错、FRU 异常时
  fru 报错、LAN 异常时 lan print 显示 0.0.0.0、控制器重启时提示最近重启）。
- 修了一个 bug：`lspci` / `lspci -vv` 之前对任何 GPU 故障都直接不输出，
  导致“GPU 未识别”时按 nvidia-smi 提示去查 lspci 却查不到任何东西；
  现在只有 GPU 真的不在总线上（掉卡 / 未识别）时才显示未枚举行，
  其他 GPU 故障（ECC、功耗限制、进程卡死等）lspci 照常列出设备。

### 三种训练难度（故障注入中心新增难度选择器）

- 初级：故障现象明显、提供命令提示（DIFFICULTY_HINTS）、单一故障、
  有诊断引导；可观测性升一级。
- 中级：日志不完整、需要多个命令排查、有历史告警、需要交叉验证、
  存在易混淆现象；可观测性不变。
- 高级 L3：不提前告知根因、不保证 dmesg 能发现、可能多故障、可能间歇、
  可能历史告警、监控数据可能不完整、需要判断业务影响、需要制定维护和
  恢复方案、需要完成复盘；可观测性降一级，高级不能通过单条命令直接
  获得诊断答案。
- 难度随 localStorage 保存/恢复（持久化键改为 `gpu-sim-state-v17-1`）。

### 评分系统重构（替换只有对错的盲测评分）

- 100 分制：故障现象识别 10、排查方向选择 15、命令使用正确性 15、
  证据收集完整性 20（内核日志 / 传感器 / 部件专查 / 业务进程四组）、
  根因判断准确性 20、处理方案合理性 10、恢复验证与复盘 10。
- 扣分（按命令日志可检测的落地）：无证据修硬件 -10、未确认业务影响就
  重启 -10、未检查数据任务就强制断电 -10、未检查硬件状态就直接换部件
  -10（硬件替换会记入训练日志）、忽略历史告警 -5。
- 记录用户执行过的所有命令（TerminalManager.trainingLog，上限 200 条，
  带有效/无效标志），形成完整排障时间线；评分在工单卡片、盲测诊断提交
  （终端打印 [SCORE] 明细）、故障报告（附评分段 + 排障时间线）三个节点
  汇总展示。
- 未完成：扣分项“忽略其他数据源的矛盾信息”与“故障未修复就提交恢复”
  暂无法可靠检测，未实现（见“诚实说明”）。

### 3D 工作台联动

- 保留 3D 机柜、服务器、GPU、拆装、终端、BMC、设备详情、故障注入、
  备件、维护台账、巡检。
- 新增联动：节点模型里的 GPU 风扇按终端数据转速转动——风扇停转的
  服务器，3D 风扇也停转；低转速/控制器异常时按比例放慢。
  机柜状态 LED（故障红灯闪烁）、故障服务器辉光高亮、故障设备自动定位
  均与终端数据联动；终端显示 GPU 故障时 3D GPU 显示故障辉光，
  不再显示健康。
- 已知限制：拆解视图里单个 DIMM 的 3D 网格不会随 DIMM 下线隐藏，
  内存容量变化只体现在终端（free/dmidecode/edac-util）与设备详情面板，
  不体现在 3D 内存条网格上。

## v16 改了什么

### 故障状态机与数据联动全面修复（核心重构）

- 问题：Rack-10-Server-01 的 Fan 2 风扇故障修好后，实时传感器已回到
  8000 RPM，右侧设备详情面板却还显示“已定位：风扇停转 · 待修复”；
  维修时 `verified=true` 是无条件直接置 true，没有真正跑验证；
  盲测风扇故障时 sensors / BMC 读到的风扇转速一直是 8000 RPM，和
  dmesg / SEL 里的 0 RPM 告警互相矛盾；修好后 dmesg / SEL 历史丢失；
  没有统一的故障时间线；刷新页面后状态全部重置。
- 根因：实时状态和诊断状态共用一套粘性 userData 标志
  （blind / diagnosed / isFaulty），repairFaultRecord 只把
  FaultEngine 记录置 repaired 并调 syncLegacy，syncLegacy 清不掉
  diagnosed / diagnosis / blindFault；powerState 没有盲测 legacy
  兜底；selEntries / dmesgLines 只读活动记录。

### 五种状态分离（FaultEngine 层）

1. 实时硬件状态 = 活动 FaultEngine 记录 + 派生状态
   （memState / gpuState / thermalState / powerState / networkState /
   diskState，只读活动记录）。
2. 历史故障事件 = 只追加的事件日志（带真实模拟时间戳、服务器、类别、
   位置、严重程度、计数），SEL、dmesg 累计行、时间线都读它；
   repaired / cleared 的记录保留在历史里，不删除。
3. 故障诊断状态 = 每台服务器的诊断记录（阶段、结论、提交时间、验证
   结果），与实时状态分离；诊断结论是历史，故障修复后不再作为当前
   状态展示。
4. 维修工单状态 = 工单记录，带 8 个阶段（发现→数据采集→故障分类→
   多命令交叉验证→故障定位→维修操作→恢复验证→关闭工单），阶段从
   终端命令历史和工单真实状态派生。
5. 故障影响状态 = 从实时状态派生（热降频、时钟降速、容量下降、冗余
   丢失、链路断开等），只算当前活动记录，条件消失即解除。

### 面板改成分区展示（全部动态，禁止写死）

- 右侧设备详情面板新增六个分区：实时硬件状态、历史故障、诊断状态、
  热状态、维修工单、故障时间线。面板当前状态只从实时状态算；
  diagnosed / diagnosis 只进“历史/诊断”分区展示。
- 热状态分区按实时条件算：降频中 / 未触发降频 / 风扇故障日志曾报告
  降频但当前温度未满足条件（历史日志行不代表当前状态）。
- 时间线最近 10 条事件 + 待验证 / 待验收 / 待修复项，随新事件追加。

### 恢复验证门（修掉无条件 verified=true）

- 维修操作后必须跑真实的恢复验证：按故障类别跑对应的验证命令输出
  （风扇查 sensor / sensors、内存查 edac-util、GPU 查 nvidia-smi、
  网络查 ip link、磁盘查 smartctl / df、BMC 查连通性），验证通过
  才允许进入“待验收 / 关闭工单”；验证不通过回滚并打印 FAIL，
  不显示维修完成；生成报告后工单才关闭。
- 验证窗口期的 legacy 兜底已统一修掉：记录已 repaired、syncLegacy
  还没跑时，powerState / thermalState / bmcState / memState /
  gpuState / diskState / netState 的盲测兜底不再把已修好的设备
  算成故障，否则验证永远失败。兜底条件统一为
  “无引擎故障或盲测故障”，盲测 + 引擎混合故障时兜底仍生效。

### 盲测风扇假正常修复 + 其他 11 类故障同样检查

- powerState 补盲测风扇 legacy 兜底：盲测风扇故障 = FAN2 0 RPM，
  只在无活动 cooling 记录时兜底。盲测风扇故障现在 sensors / BMC /
  dmesg / SEL 四处同步告警 0 RPM。
- dmesg / journal 历史行不再跳过 recordId 为 null 的盲测事件，
  否则盲测故障在 dmesg 里完全看不到。
- 场景日志文本按实际注入位置本地化（风扇编号、DIMM 插槽、磁盘设备
  名、fx 设备名、场景名 label 都跟位置走）；新增磁盘空间耗尽
  （disk-full）引擎场景和三个 BMC 场景（连接超时、固件无响应、
  响应缓慢）；故障注入中心新增 BMC 页签；BMC 中断时 ipmitool
  全部报错（提示用 Linux 侧命令交叉验证或先修复 BMC）。
- 内存验证删掉多余的第三项检查：同一插槽的 CE 是另一条独立记录，
  有自己的维修流程，不应阻塞下线修复的验证。

### 状态持久化（用户测试 6）

- 统一故障状态（FaultEngine 活动记录、历史事件日志、诊断记录、
  工单状态、edacHistory 累计计数、盲测状态、终端命令历史、各服务
  器故障标志、故障列表、选中设备）持久化到 localStorage，键
  `gpu-sim-state-v16-1`，带版本号，页面加载时恢复；故障注入中心
  新增“重置模拟状态”按钮清掉持久化数据；存储不可用时降级为内存态
  并在控制台提示。

### 数据更新时间

- `sensors` 首行、`ipmitool sensor list` / `sdr` 表格输出前、
  设备详情各分区都显示“数据更新于 HH:MM:SS（模拟采样）”；
  SEL / dmesg / 时间线每条记录带时间戳。

## v15 改了什么

### 内存统计一致性修复（底层统一状态，不是只改终端文字）

- 问题：DIMM_A1 下线后总内存只剩 768GiB，但 `/proc/meminfo` 里
  MemAvailable 还是写死的 823400000 kB，大于 MemTotal；`free -h` 下线
  时 used 写死 986GiB，大于 total 768GiB；先出 CE 再下线，历史 CE 计数
  直接清零。
- 修复 1——统一内存模型：新增 `FaultEngine.memoryStats(server)`，由
  `memState()` 派生，是 `free -h` 与 `cat /proc/meminfo` 的唯一数据源。
  total = 在线 DIMM 容量之和（每条 256GiB，SIZE-ERR 128GiB，下线 0）。
  全程满足 used + free + buff/cache = total、0 ≤ free ≤ total、
  0 ≤ available ≤ total（available = free + 可回收的一半缓存再 clamp），
  Swap 独立统计（8.0Gi）。健康态保持 v14 基线（1024GiB 时 used 212、
  free 789、buff/cache 23），其他容量按比例换算，不再写死 GiB 数。
- 修复 2——下线后容量同步：DIMM_A1 OFFLINE 后，`free -h`、
  `/proc/meminfo`、`dmidecode -t 17`、`edac-util`、dmesg 都按 768GiB
  （3 条在线）算，DIMM_A1 显示 OFFLINE，其余三条正常。同一插槽多条
  记录共存时（先 CE 再下线）按最严重状态合并，下线优先于 CE。
- 修复 3——历史 CE/UE 计数保留：FaultEngine 新增按服务器、按插槽的
  累计计数器 `edacHistory`（真实 EDAC 计数器语义：粘性）。注入、tick
  递增、维修、解除都不清零；`edac-util -v`、sensor MEM ECC、dmidecode
  状态行、`ras-mc-ctl`、dmesg 累计行、新 sysfs 文件都能看到累计值。
  修复后容量恢复 1024GiB、DIMM 回 OK，累计计数作为历史保留；只有
  显式清除（重置，`clearAll`）才把计数归零。
- 修复 4——新增命令：`cat /sys/devices/system/edac/mc/mc0/ce_count`
  输出 MC0 累计 CE 总数（一个数字），`ue_count` 同理；另支持
  `mc0/csrow0-3/ce_count`、`ue_count` 单插槽累计值；不存在的 sysfs
  路径仍报 No such file or directory。

## v14 改了什么

### 盲测内存故障：EDAC 统计不同步（已修复）
- 问题：点“模拟突发随机故障”抽到内存故障时，dmesg 和 SEL 能显示
  `EDAC MC0: 1 CE memory read error`，但 `edac-util -v` 显示
  `mc0: 0 UE, 0 CE`，`sensor list` 里 MEM ECC CE 是 0，dmidecode 显示
  所有 DIMM 都 OK——三处对不上。
- 根因：随机盲测故障只设置 `faultType='memory'`、`blindFault=true`，
  不创建 FaultEngine 记录；而且 `syncLegacy()` 遇到盲测故障直接 return；
  `FaultEngine.memState()` 只读 FaultEngine 的活动记录，没有像
  gpuState/diskState/networkState/thermalState 那样给旧版盲测故障留
  legacy 兜底。
- 修复：在 `memState()` 里加 legacy 兜底（和 gpuState/diskState 写法一致）：
  没有活动的 FaultEngine 内存记录、服务器状态为 faulty、faultType 为
  'memory' 时，DIMM_A1 返回 CE=1，其他三条 DIMM 保持 OK、0、0。
  `edac-util`、`sensor list`、`dmidecode`、`free`、`ras-mc-ctl` 都是
  读 `memState` 的，修这一处就全对上了。
- 盲测内存故障的正确表现（FAULT_TYPES.memory 本来就是一次 CE）：
  MC0 CE=1、DIMM_A1 CE=1、其他 DIMM 0；`edac-util -v` 显示
  `mc0: 0 Uncorrectable Errors (UE), 1 Correctable Errors (CE)`，
  `csrow0: DIMM_A1: 1 CE, 0 UE`；dmidecode 显示
  `DIMM_A1 Status: Faulty (CE, CE 1)`；dmesg、edac-util、SEL 三处都指向
  DIMM_A1；故障清除/诊断完成后计数回到 0。
- 没有重复计数：盲测未完成时故障注入中心是挡住的（“盲测进行中，请先完成
  诊断再注入新故障”），两条路径不会同时存在内存记录；兜底还要求
  `!engineFault`，有 FaultEngine 记录时以记录为准。
- 故障注入中心注入 CE 的路径本来就是通的，这次没动，只做了回归验证。

## v13 改了什么

### 1. BMC 命令体系补齐——Bash 模式与 BMC 模式共用同一份 ipmitool 实现
- 之前两套实现：Bash 模式走 `linesIpmi`，BMC 模式是旧式全字符串精确匹配，
  后者连 `ipmitool sdr elist` 都报 `Invalid command`。v13 统一成一份
  `resolveIpmi`，两种模式共用，行为一致。
- 补齐的命令（Bash 模式和 BMC 模式都能用）：
  - SEL：`sel list`、`sel elist`、`sel get <ID>`、`sel info`、`sel clear`（需确认）、
    `sel time get`、`sel time set <时间>`
  - 传感器：`sdr list`、`sdr elist`（带阈值列）、`sdr get <传感器名>`、
    `sdr type temperature|fan|power`、`sensor list`、`sensor get <传感器名>`
  - 机箱：`chassis status`、`chassis restart_cause`、`chassis identify [秒]`、
    `chassis policy list`、`chassis power status|on|off|cycle|reset|soft`
  - BMC 网络：`lan print 1`、`channel info <通道号>`、
    `channel getaccess <通道号> <用户号>`、`user list <通道号>`、`mc guid`
  - BMC 管理：`mc watchdog get|off|reset`、`mc reset cold`（需确认）、`mc info`
  - 启动管理：`chassis bootparam get 5`、`chassis bootparam set 5 [pxe|disk|cdrom|bios]`
    （set 后 get 能查到改过的值）、`chassis bootdev pxe|disk`
  - 硬件资产：`fru print`、`fru read <id>`（只有 ID 0，其他 id 报错）

### 2. 命令必须返回真实的模拟值
- 每个命令返回符合真实 ipmitool 输出格式的数据，数值全部来自 FaultEngine
  当前状态：温度、风扇转速、PSU 状态、SEL 条数、FRU 序列号都和当前故障一致。
- 不存在的设备/传感器/SEL ID/通道/用户/FRU ID 返回合理错误
  （`Invalid sensor name`、`SEL entry not found`、`No such device` 等），
  并提示可用值；不再无条件显示成功。

### 3. 命令之间必须有关联
- 所有 BMC/传感器/SEL 输出统一从 FaultEngine 的同一份状态读取，不再各编一套数。
  例如注入 FAN1 转速为 0 后，`sensor list`、`sdr elist`、`sel elist` 都能看到
  对应异常（Fan1 0 RPM、状态 cr、SEL 里有风扇事件）；解除后三处一起恢复。
- BMC、Linux、GPU 三侧联动：GPU 温度过高时 `ipmitool sensor`、`sensors`、
  `nvidia-smi -q -d TEMPERATURE` 三处温度一致；内存 UE 时 edac-util、
  dmesg、SEL 三处都指向同一 DIMM 插槽。
- 修复了一个 v12 的 bug：`sel clear` 后 FaultEngine 的新故障记录仍会显示，
  因为 `selEntries` 没检查 `selCleared`；v13 已修，新故障注入后 SEL 重新出现。

### 4. 危险操作必须有确认机制
- `power off`、`power cycle`、`power reset`、`power soft`、`sel clear`、
  `mc reset cold`、`mc watchdog off`：首次输入只打印警告并提示输入 `yes` 确认，
  随后输入 `yes`（或 `y`）才执行；输入其他内容则取消且该命令不执行。
  确认过程写进命令历史（报告里的排查命令也能看到）。
- 不用浏览器弹窗，走终端内交互。

### 5. 盲测诊断下拉框展开为具体错误
- 下拉框改成 optgroup 分组：GPU 故障组（Xid 79 掉卡、双比特 ECC、驱动初始化失败、
  温度过高降频、显存页错误、利用率卡死/训练中断）、内存故障组（DIMM UE、DIMM CE
  持续增加、内存条掉线、容量识别异常、MCE）、内存溢出组（OOM）、网络故障组
  （网卡 DOWN、丢包、延迟过高、速率降级、光模块异常、IB 链路中断）、散热故障组
  （CPU 温度过高、风扇停转、液冷流量不足、进风温度过高）、磁盘故障组（SMART、
  NVMe 介质错误、硬盘掉线、I/O Error、RAID 降级）、PCIe 降级组（Gen1 x8）、
  系统崩溃组（内核 Panic）。
- 选项 value 保持原来的类别键不变，计分逻辑不变；诊断报告里显示用户选中的
  具体错误文字，不只显示类别。

## 诚实说明

- JS 语法已检查（module 脚本 `new Function` 语法检查通过）；v17 用
  Node 桩测试通过 **255 项断言**（从真实 index.html 提取相关函数原文
  运行），包括 v16 的 119 项回归断言（内存、风扇、GPU Xid、网络、
  DIMM 下线的实时/历史分离与持久化，工单 8 阶段改为 9 阶段、dmesg
  风扇行改为线索行、BMC 失联 dmesg 改为 none 等按 v17 新行为更新）
  和 136 项 v17 新增断言，逐项对应用户验收测试 1–18：GPU ECC
  （nvidia-smi -q 查 SBE、dmesg 只有线索行）、GPU Xid（真实 Xid 日志
  保留、lspci 不枚举、修好后恢复）、PCIe 降宽（LnkCap x16 对 LnkSta
  x8、无 AER 日志）、DIMM 脱落（free/dmidecode 768GiB）、内存 CE
  （CE 增长但 UE 仍为 0）、Fan 2 停转、PSU 冗余丢失、磁盘空间 100%、
  inode 耗尽（df -h 未满、df -i 100%）、网络丢包（ping 25% 丢包但
  链路 UP）、RDMA 异常（ibstat/ibv_devinfo/rdma 三处 Down）、BMC
  心跳丢失（dmesg 无行、journal 有线索、ipmitool 报错、sensors 可用）、
  GPU 训练进程卡死（利用率 0% 但 GPU 正常、ps 显示 D 状态、dmesg
  只有“Training worker stalled.”）、GPU 温度异常（95°C + 热降频）、
  GPU Fallen Off Bus（nvidia-smi Not Found、lspci 未枚举）、GPU 功耗
  限制（38°C 正常但 SW Power Cap 降频）、液冷流量异常（2.1 L/min）、
  多故障组合（分别注入、分别验证、修一个仍剩一个）；另有难度影响
  可观测性（初级给明确行、高级 dmesg 无行、sensors 不受影响）、
  九阶段工单 + 处理方案 + 100 分评分（总分 0–100、7 个分项、扣分
  生效）、12 个新增命令全部可用、PCIe AER 历史、通道降级、CRC、
  BMC LAN、磁盘只读、显存不足。index.html 和 GLB 本地 HTTP 都是
  200；没有做过真机浏览器渲染测试。
  重点看一眼：Fan 2 故障修好后，面板当前状态是不是回到“正常”，
  历史故障分区里是不是还留着 Fan 2 曾发生 0 RPM 告警（带时间、
  次数），SEL 里是不是还查得到那条历史事件；刷新页面后故障
  状态是不是还在。
- 已知遗留问题（v11 就有）：elements 对象引用的 7 个 FPS 覆盖层元素
  （fps-toggle-button 等）在 HTML 里不存在，引用为 null；不影响使用。
- 双风扇故障同时活动时，两条记录互相牵制、维修都会验证失败，需先
  用“解除故障”清掉一条再维修另一条（FAIL 提示会引导），这是按
  真实传感器状态验证的必然结果，不是 bug。
- 场景 dmesg 里的硬件地址部分（如 Chan#0_DIMM#0）未随位置重映射，
  只有可读的设备名部分做了本地化。
- v17 未完成事项：扣分项“忽略其他数据源的矛盾信息”与“故障未修复就
  提交恢复”暂无法可靠检测，未实现；`systemctl status dcgm` 报错
  “Unit dcgm.service could not be found”（单元名不在 systemctl 的模拟
  单元表里，命令本身存在）；拆解视图单个 DIMM 的 3D 网格不随 DIMM
  下线隐藏（见上）；难度为高级时，历史事件行按注入时的可观测性保留，
  不随当前难度改写（环形缓冲语义，属有意设计）。

## 怎么打开

解压 `gpu-datacenter-v17.zip`，进 `simulator-v17` 文件夹，双击 `启动.bat`，
浏览器打开 http://127.0.0.1:8080/。黑窗口不要关。
Windows 11 运行说明：需要 Python（`启动.bat` 用 `py -m http.server`
起本地服务，Windows 11 自带 Python 3 或从 Microsoft Store 安装即可）；
不要用中文路径解压（路径含中文时 http.server 仍可工作，但建议用英文
路径避免意外）；端口 8080 被占用时黑窗口会报错，关掉占用程序或改
`启动.bat` 里的端口号；three.js 从 CDN 加载，首次打开需要联网。
哪些是模拟操作：全部故障、传感器读数、命令输出、SEL/dmesg 日志、
BMC 响应、3D 机房都是本地模拟数据，不连接任何真实硬件；“硬件替换”
“重启”“断电”等操作只改模拟状态，不触碰真实机器。
