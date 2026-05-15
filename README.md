# 一个小表格 / A Little Table

> **企业信息基因编码可视化系统 MVP**  
> **Enterprise Information DNA Encoding Visualization System MVP**

[中文](#中文) | [English](#english)

---

## 中文

### 是什么 / What

「一个小表格」是一款将**二维表格三维化**的数据可视化工具。它以 **DNA 双螺旋结构**为隐喻，把企业的时间、地点、人物、事件、数值、原因六维信息串通为连续的、可延伸的信息体。

### 为什么 / Why

现有表格软件（如 Excel、飞书多维表）在极短信息片段中反复跳转，是低效的。DNA 结构与数据图表同构——都是"承载信息、显化信息"的载体。DNA 的信息密度和连贯性远超现有图表。

**核心洞察：** 企业是"群体生命体"，其信息结构即其"基因编码"。这个工具是该生命体的记忆系统。

### 功能 / Features

| 功能 | 说明 |
|------|------|
| 🧬 DNA 隐喻 | 双链并行：链A（结构信息）+ 链B（事件信息），互补配对 |
| 📊 三维表格 | X轴时间、Y轴数值、Z轴层级深度 |
| 🔗 层级链结构 | 父体/子体/事件 可拖拽排序与嵌套 |
| 🖱️ Shift/Ctrl 多选 | Shift范围选、Ctrl加选，与导航栏联动 |
| ✏️ 单击编辑 | 所有单元格单击即编辑，链名实时同步导航栏 |
| 📦 群组操作 | 多选→创建共同父体；右键→解散归入上级 |
| 🎨 飞书风格 | Universe Design + DNA暗色模式 |
| 💾 保存导出 | JSON / HTML / Excel 三种格式 |

### 目标用户 / Target

初期 **10-50人中小企业**，降低 ERP 实施成本；后期大型集团。

### 技术栈 / Tech Stack

纯前端 HTML + CSS + JavaScript，零依赖运行。

### 文件说明 / Files

```
MVP/
├── index.html          # 主程序（单文件应用）
├── README.md           # 说明文档
└── index_backup_*.html # 迭代备份
```

---

## English

### What

"A Little Table" is a data visualization tool that transforms **flat 2D tables into 3D visualizations**. Using the **DNA double-helix** as a metaphor, it weaves enterprise information into continuous, extendable information bodies.

### Why

Existing spreadsheet tools force users to jump between short information fragments — inefficient and cognitively costly. DNA structure is isomorphic with data charts: both carry and manifest information. DNA's information density and coherence far exceed conventional charts.

**Core insight:** An enterprise is a "collective organism"; its information structure is its "genetic code." This tool serves as that organism's memory system.

### Features

| Feature | Description |
|---------|-------------|
| 🧬 DNA Metaphor | Dual-chain structure: Chain A (structural) + Chain B (event), complementary pairing |
| 📊 3D Table | X-axis=Time, Y-axis=Value, Z-axis=Hierarchy depth |
| 🔗 Hierarchical Chains | Parent/child/event nested structure with drag-and-drop |
| 🖱️ Shift/Ctrl Multi-select | Shift=range, Ctrl=toggle, synced with sidebar |
| ✏️ Click-to-Edit | Single click to edit any cell; chain names sync in real-time |
| 📦 Group Operations | Multi-select → create common parent; right-click → dissolve to parent |
| 🎨 Feishu-Style UI | Universe Design System + DNA dark mode |
| 💾 Export | JSON / HTML / Excel formats |

### Target Users

Initially **SMEs with 10-50 employees** to reduce ERP implementation costs; larger enterprises in the future.

### Tech Stack

Pure frontend: HTML + CSS + JavaScript. Zero dependencies.

---

**作者 / Author:** 尘先生 (程志豪) · [Ange1314](https://github.com/Ange1314)  
**项目代号 / Codename:** DNA-Data  
**许可证 / License:** MIT
