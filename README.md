# 一个小表格 / A Little Table

> **企业信息基因编码可视化系统 MVP**
> Enterprise Information DNA Encoding Visualization System MVP

[中文](#中文) | [English](#english)

---

## 中文

### 是什么 / What

「一个小表格」是一款把**二维表格变成可交互信息结构**的数据可视化工具。它用"层级链"把一件事的时间、地点、人物、事件、数值、原因串成一条可延伸的线，多条链并排就构成一张图。

### 理念 / Philosophy

我们认同这样一个判断：**企业是"群体生命体"，它的信息结构就是它的"基因编码"**。表格是基因的载体，而可视化是让基因被看见的方式。这套隐喻是项目的出发点，也是它想长期走下去的方向。

> 注：早期版本曾以 DNA 双螺旋、3D 视图作为核心呈现。当前 MVP 收敛到"层级链 + 2D 视图"，把底层结构做扎实，再谈更丰富的表达。

### 功能 / Features（当前版本）

| 功能 | 说明 |
|------|------|
| 🧬 层级链结构 | 事件按"父体/子体/事件"嵌套成链，Lv8 可见根到 Lv1 最深叶，可拖拽排序 |
| 📊 2D 视图 | X 轴=时间、Y 轴=数值、Z 轴=层级；支持旋转、平移、缩放、双击复位 |
| 🔗 事件成链 | 单元格 → 事件 → 链 → 多链并排，从"点"到"面"逐层构建 |
| 🖱️ 多选与编辑 | Shift 范围选 / Ctrl 加选；单击即编辑，隐藏与锁定状态可见 |
| 📏 单位系统 | 数值列带正式单位符号（CNY / kg / m / h…），图表按单位分层 |
| 📦 编组与解散 | 多选编为共同父体（Ctrl+G），右键解散归入上级（Ctrl+Shift+G） |
| 📥 导入导出 | 支持 XLSX / CSV / JSON 导入，JSON / HTML / Excel 导出 |
| 💾 本地存储 | 数据保存在浏览器本地（localStorage），无需后端即可使用 |
| 🔐 账号（可选） | 邮箱登录/注册、验证码重置密码；多用户云端同步当前未启用 |

### 目标用户 / Target

初期面向 **10-50 人中小企业**，用更低的成本把散落的信息串成结构；后期扩展到更大规模的组织。

### 技术栈 / Tech Stack

- 纯前端单文件 HTML + CSS + JavaScript，主程序零框架依赖。
- 图表用原生 Canvas 绘制，不依赖 DOM 图表库。
- **按需 CDN 加载**：XLSX 解析（`cdn.sheetjs.com`）与 3D 渲染库（`jsdelivr`）在用到时才拉取；离线时核心功能仍可用。
- 可选后端：Supabase（账号）、DeepSeek / OpenAI 兼容接口（AI）。这两项需联网并自行配置，不影响本地使用。

### 运行 / Run

直接用浏览器打开 `index.html` 即可。若需要本地文件读写能力，通过一个 localhost 服务打开（HTTPS 的安全上下文要求）。

### 文件说明 / Files

```
├── index.html   # 主程序（单文件应用）
├── README.md    # 说明文档
└── LICENSE      # MIT 许可证
```

---

## English

### What

"A Little Table" turns flat 2D tables into an interactive information structure. It uses hierarchical chains to connect an event's time, place, people, value and cause into an extendable line; multiple chains side by side form a map.

### Philosophy

We believe an enterprise is a "collective organism" and its information structure is its "genetic code." A table is the carrier of that code; visualization is how the code becomes visible. This metaphor is where the project started and where it aims to go.

> Early versions used DNA double-helix and 3D views as the main presentation. The current MVP focuses on hierarchical chains + 2D views — solid foundations first, richer expression later.

### Features (current)

| Feature | Description |
|---------|-------------|
| 🧬 Hierarchical chains | Parent/child/event nesting (Lv8 root → Lv1 leaf), drag to reorder |
| 📊 2D view | X=Time, Y=Value, Z=Hierarchy; rotate, pan, zoom, double-click reset |
| 🔗 Event chaining | Cell → event → chain → multi-chain, from point to plane |
| 🖱️ Select & edit | Shift range / Ctrl toggle; click to edit; hidden & locked states visible |
| 📏 Units | Formal unit symbols (CNY / kg / m / h…), charts layered by unit |
| 📦 Group / dissolve | Ctrl+G to group, Ctrl+Shift+G to dissolve |
| 📥 Import / export | XLSX / CSV / JSON in; JSON / HTML / Excel out |
| 💾 Local storage | Data stays in browser localStorage — no backend required |
| 🔐 Accounts (optional) | Email signup/login, password reset; cloud sync not enabled yet |

### Target

Initially SMEs with 10-50 employees; larger organizations later.

### Tech Stack

- Single-file HTML + CSS + JavaScript. No framework for the core.
- Native Canvas rendering — no DOM chart library.
- **On-demand CDN**: XLSX parsing (`cdn.sheetjs.com`) and 3D library (`jsdelivr`) load only when used; core features work offline.
- Optional backends: Supabase (accounts), DeepSeek / OpenAI-compatible API (AI). Both need network and your own config; neither is required for local use.

### Run

Open `index.html` in a browser. For local file read/write, serve it over localhost (secure-context requirement).

---

**作者 / Author:** 尘先生 (程志豪) · [Ange1314](https://github.com/Ange1314)  
**项目代号 / Codename:** DNA-Data  
**许可证 / License:** MIT
