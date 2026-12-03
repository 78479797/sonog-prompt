# My Prompt Reverse · 高保真图片反推与闭环修词 Skill

> **作者**：**SOnOg** ｜ **联系方式（Q/V）**：`78479797`  
> **服务支持**：正价开通 GPT 会员 · 接定制更多设计类 SKILL

专为 **设计宣传 / 商业海报 / 全品类高保真生图** 打造的 AI 视觉提示词反推与迭代引擎，支持跨设备同步，兼容 **Antigravity、Codex、Claude Code**。

---

## 核心能力

1. **5 大创作模式**：整图高保真复现、画风 DNA 迁移（零题材泄漏）、构图/版式骨架复用、**商业宣传与电商海报专项拆解**、**生图联动与成图闭环修词**。
2. **14 维深度视觉反推引擎**：前置 3–5 个视觉锚点，采用 9 宫格空间坐标与占比量化、光影物理链（光源→高光→投影→反光）、零脑补纪律与图内文字防注入隔离。
3. **商业宣传特化**：拆解版式网格、视觉动线、主副标题/卖点/CTA 层级、60-30-10 品牌配色与防文字乱码安全区。
4. **双模型输出适配**：
   - **自然语言模型（默认）**：即梦（Seedream）/ Gemini / GPT Image / FLUX，输出语义严格一致的中英双语自然语言提示词，关键限制转为正向可见约束。
   - **Midjourney 模式（按需）**：输出高密度英文短句 + `--ar` / `--style raw` / `--stylize` / `--no` 参数尾巴。
5. **生图与闭环修词**：支持在 Antigravity 内反推完直接出图验证，或带回外部成图按 `P0 结构/边界 → P1 主体/串题 → P2 光影/质感` 分级定点修词，只改根因句，不推翻已生效描述。

---

## 项目结构

```text
my-prompt-reverse/
├── SKILL.md                              # 核心入口：5 模式路由、锚点纪律与交付标准
├── references/
│   ├── deep-analysis-engine.md           # 14 维深度视觉反推引擎（空间量化 + 光影链）
│   ├── commercial-design-guide.md        # 设计宣传 / 商业海报 / 电商视觉专项
│   ├── category-playbooks.md             # 11 大通用全品类反推手册
│   ├── illustration-dna.md               # 插画内容/画风解耦 + 10 维 DNA + 冲突消解
│   ├── model-adapters.md                 # 自然语言模型 & Midjourney 双引擎输出规范
│   └── repair-loop.md                    # 生图联动与 P0/P1/P2 闭环定点修词指南
├── scripts/
│   ├── sync-skill.ps1                    # Windows 一键同步安装脚本
│   └── sync-skill.sh                     # macOS / Linux 一键同步安装脚本
└── README.md
```

---

## 多设备同步与安装指南

### 方式 A：Windows 纯小白一键安装（免装 Git）
1. 点击仓库右上角绿色 **`<> Code`** → **`Download ZIP`** 下载并解压。
2. 直接双击文件夹里的 **`点我一键安装.bat`** 即可自动安装完成（详见同目录的 `使用说明（先看我）.txt`）。

### 方式 B：命令行安装与跨设备同步（推荐）
**Windows（PowerShell）**：
```powershell
git clone https://github.com/78479797/sonog-prompt.git
cd sonog-prompt
.\scripts\sync-skill.ps1
# 如需同时同步到 Codex 和 Claude Code：
# .\scripts\sync-skill.ps1 -Targets antigravity,codex,claude
```

**macOS / Linux**：
```bash
git clone https://github.com/78479797/sonog-prompt.git
cd sonog-prompt
chmod +x scripts/sync-skill.sh
./scripts/sync-skill.sh
# 如需同时同步到 Codex 和 Claude Code：
# ./scripts/sync-skill.sh antigravity codex claude
```

以后只要在任意一台设备更新了规则：`git push` 推送，其他设备 `git pull` 后再跑一次同步脚本即可全部保持最新。

---

## 常用触发示例

- **整图复现**：`用 my-prompt-reverse 反推这张图，给我中英双语提示词。`
- **商业海报换产品与文案**：`沿用这张海报的商业版式和配色，把主体换成无线降噪耳机，主标题改为“静享此刻”，副标题“旗舰主动降噪”。`
- **Midjourney 专用输出**：`借这张图的画风画一杯冰美式，输出 Midjourney 格式，3:4 竖幅。`
- **反推 + 直接出图验证**：`反推这张图的构图，主体换成抹茶蛋糕，然后直接帮我出图看看效果。`
- **成图定点修词**：`图一是原图，图二是即梦生成的图，主体底部被裁掉了而且背景太乱，帮我对照旧词定点修改。`

---

## 作者与定制服务

- **署名**：**SOnOg**
- **联系方式（Q/V）**：`78479797`
- **业务支持**：
  - 正价开通 GPT 会员
  - 承接定制更多专属设计宣传 / 商业视觉 / AI 工作流 SKILL
