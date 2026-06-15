---
name: mindmap-palette
description: Curated professional color palettes, design rules, and SVG layout algorithms for HTML mind maps. Use when the user asks for mind map styling, non-AI-aesthetic color schemes, or wants to make their HTML mindmap look more professional and less "AI-generated." Provides ready-to-use CSS variable palettes, anti-AI-slop design principles, and a proven collision-free radial layout algorithm.
---

# Mind Map Palette — 去 AI 感的思维导图

## 触发条件

当用户：
- 要求生成或美化 HTML 思维导图
- 抱怨 AI 生成的配色"太 AI 感"
- 想要专业的、克制的、有品位的配色方案
- 需要把现有思维导图的配色改得更成熟

## 使用方式

1. 根据用户语境选一个最合适的色板
2. 将「设计铁律」中的规则作为硬约束
3. **必须遵守「SVG 布局算法」中的四条规则**，确保矩形不重叠、线段连在边中点
4. 如果用户有明确的风格偏好（极简/温暖/杂志/暗色），优先匹配对应的色板

---

# 第一部分：配色

## 精选色板（CSS 变量）

### 1. 极简石墨 — 最通用，像 Linear / Notion

```
--mm-bg: #FAFAF9;
--mm-node-bg: #FFFFFF;
--mm-node-border: #E7E5E4;
--mm-node-text: #292524;
--mm-line: #D6D3D1;
--mm-accent: #78716C;
--mm-tag-bg: #F5F5F4;
--mm-tag-text: #57534E;
```

### 2. 大地温润 — 像 Moleskine 笔记本

```
--mm-bg: #FDF8F0;
--mm-node-bg: #FFFBF5;
--mm-node-border: #D7CCC8;
--mm-node-text: #3E2723;
--mm-line: #BCAAA4;
--mm-accent: #8D6E63;
--mm-tag-bg: #EFEBE9;
--mm-tag-text: #5D4037;
```

### 3. 北欧雾蓝 — 低饱和治愈系

```
--mm-bg: #F4F6F9;
--mm-node-bg: #FFFFFF;
--mm-node-border: #DCE3EB;
--mm-node-text: #2E3A46;
--mm-line: #C5CFDA;
--mm-accent: #7B8FA1;
--mm-tag-bg: #EDF1F5;
--mm-tag-text: #4A5B6B;
```

### 4. 杂志印刷 — 像 Monocle / Kinfolk

```
--mm-bg: #FFFDF7;
--mm-node-bg: #FFFFFF;
--mm-node-border: #D9D2C5;
--mm-node-text: #1A1A1A;
--mm-line: #C4BBAF;
--mm-accent: #C04000;
--mm-tag-bg: #F7F3EC;
--mm-tag-text: #5C4B3A;
```

### 5. 暗夜板岩 — Linear / Vercel 暗色

```
--mm-bg: #0D0D0D;
--mm-node-bg: #1A1A1A;
--mm-node-border: #2E2E2E;
--mm-node-text: #ECECEC;
--mm-line: #333333;
--mm-accent: #888888;
--mm-tag-bg: #262626;
--mm-tag-text: #A0A0A0;
```

### 6. 中国水墨 — 留白与墨色

```
--mm-bg: #F9F8F6;
--mm-node-bg: #FBFAF8;
--mm-node-border: #C8C0B0;
--mm-node-text: #2B2B2B;
--mm-line: #BFB8A8;
--mm-accent: #8B4513;
--mm-tag-bg: #F0EDE6;
--mm-tag-text: #5A4A3A;
```

### 7. 昭和怀旧 — 低明度复古

```
--mm-bg: #F5EDE0;
--mm-node-bg: #FFF9F0;
--mm-node-border: #C9B99A;
--mm-node-text: #3A322C;
--mm-line: #B8A88A;
--mm-accent: #9B7653;
--mm-tag-bg: #EDE3D4;
--mm-tag-text: #5C4A3A;
```

### 8. 清新薄荷 — 像 Figma 默认画布

```
--mm-bg: #F5F7FA;
--mm-node-bg: #FFFFFF;
--mm-node-border: #E1E8EE;
--mm-node-text: #1E2A35;
--mm-line: #D0D9E2;
--mm-accent: #5B8C85;
--mm-tag-bg: #EEF2F5;
--mm-tag-text: #3D5A55;
```

---

## 设计铁律

### 禁止

- ❌ 紫色渐变、蓝紫渐变、粉紫渐变
- ❌ 霓虹色、荧光色、高饱和色（HSL 中 S > 40% 要慎重）
- ❌ `box-shadow` 大面积彩色光晕
- ❌ `backdrop-filter: blur()` 玻璃拟态效果
- ❌ `linear-gradient` 多色渐变做节点背景
- ❌ 超过 3 种不同的节点颜色（只用主色 + 中性色变化）
- ❌ `border-radius` 超过 12px（卡片感太重）
- ❌ 过度动画（`transition` 只允许在 hover 上，且不超过 200ms）

### 必须

- ✅ 大面积留白，节点间距至少是节点高度的 0.8 倍
- ✅ 线条用 1~2px solid，颜色接近 `--mm-line`
- ✅ 文字统一用一种字重：标题 `font-weight: 600`，正文 `400`
- ✅ 配色中的「强调色」只用于最重要的 1~2 个节点（如中心节点或关键结论）
- ✅ 字号阶梯：根节点 14px，一级 13px，二级 12px，不要剧烈跳跃
- ✅ 字体优先用系统栈：`-apple-system, "PingFang SC", "Noto Sans SC", sans-serif`

---

## 调色原则（如果需要现场调色）

当用户提供了一张参考图或描述了一种感觉，让你现场调一个色板时，遵循：

1. **背景**：永远不要纯白 #FFF，用微暖或微冷的 off-white
2. **边框**：比背景深 8~15%，永远不要纯黑 #000 或纯灰 #999
3. **文字**：接近 #1A1A1A ~ #3A3A3A，不要纯黑
4. **强调色**：选一个低饱和度的自然色，饱和度控制在 15%~35%
5. **线条**：与边框同色系但再浅一点

色板生成后，让用户看了一眼，再问要不要微调。不要一次给 8 个方案让用户选（选择疲劳），直接给最合适的一个，用户不满意再换。

---

# 第二部分：SVG 布局算法（防重叠）

> 以下四条规则经过多轮踩坑验证，必须严格遵守。违反任何一条都会导致矩形重叠。

## 规则 1：扇区隔离

将 360° 均分为 N 个扇区（N = 分支数），每个分支独占一个扇区。主节点放在扇区中心线上，所有子节点必须完全落在本扇区内。

```
扇区宽度 = 360° / N
扇区边界 = startAngle ± 扇区宽度/2
```

检查方法：子节点网格宽度（垂直于径向）在半径 r 处的弧长投影 ≤ r × 扇区宽度（弧度）。

## 规则 2：投影分离（safeR_grid）

**这是最容易出错的规则。** 子节点网格是 axis-aligned 矩形（与 x/y 轴对齐），但分支沿径向排列。对于斜向分支，网格的宽和高**都会**在径向上产生投影，导致内缘实际位置比网格中心近得多。

必须对每个分支**单独计算**安全的 R_grid：

```javascript
function safeR_grid(mCX, mCY, ang) {
    // 1. 主节点四角在径向 ang 上的投影，取最大值
    const corners = [
        [mCX - mainW/2, mCY - mainH/2],
        [mCX + mainW/2, mCY - mainH/2],
        [mCX - mainW/2, mCY + mainH/2],
        [mCX + mainW/2, mCY + mainH/2]
    ];
    const projections = corners.map(([x, y]) =>
        (x - CX) * cos(ang) + (y - CY) * sin(ang)
    );
    const maxMain = Math.max(...projections);

    // 2. 子网格半尺寸在径向上的投影
    const gridHalfRadial =
        (gridW / 2) * Math.abs(cos(ang)) +
        (gridH / 2) * Math.abs(sin(ang));

    // 3. 保证内缘投影 > 主节点外缘投影 + 安全间距
    return maxMain + gridHalfRadial + SAFETY;
}
```

**原理：** 两个凸集（矩形）若在径向投影上分离，则存在垂直于径向的分离超平面，二维平面必定不交。

**关键教训：** 不要对所有分支使用统一 R_grid。斜向分支的 R_grid 可能比竖直分支大 100+px。

## 规则 3：边中点连接（edgeMidpoint）

线段必须连在矩形某条边的正中间，而非射线与边框的交点。

```javascript
function edgeMidpoint(cx, cy, hw, hh, deg) {
    const c = cos(deg), s = sin(deg);
    const absC = Math.abs(c), absS = Math.abs(s);
    // 判断射线命中垂直边还是水平边
    let hitVertical;
    if (absC < 0.0001) hitVertical = false;
    else if (absS < 0.0001) hitVertical = true;
    else hitVertical = (hw / absC) <= (hh / absS);

    if (hitVertical) {
        return { x: cx + (c > 0 ? hw : -hw), y: cy };  // 左/右边中点
    } else {
        return { x: cx, y: cy + (s > 0 ? hh : -hh) };  // 上/下边中点
    }
}
```

- L1（中心）→ L2（主节点）：中心在径线上，使用 `ang` 和 `ang+180` 即可
- L2（主节点）→ L3（子节点）：**必须逐叶子计算真实方向**，因为叶子可能偏离径向线

```javascript
// L2 → L3：每个叶子独立计算方向（关键！）
for (const leaf of leaves) {
    const dx = leaf.cx - mainCX, dy = leaf.cy - mainCY;
    const actualDeg = Math.atan2(dy, dx) * 180 / Math.PI;
    const mainOut = edgeMidpoint(mainCX, mainCY, mainW/2, mainH/2, actualDeg);
    const leafIn  = edgeMidpoint(leafCX, leafCY, leafW/2, leafH/2, actualDeg + 180);
    // mainOut 和 leafIn 分别是主节点外边中点和子节点内边中点
}
```

> ⚠️ 常见错误：对所有叶子使用固定角度 `ang`。在非网格模式中叶子偏离径向线，固定角度会导致线段连到错误边的错误位置。

## 规则 4：z-order 层序

严格按以下顺序输出 DOM 元素，保证矩形遮盖线段：

```
1. 所有连线（<line>）           ← 最底层
2. 所有矩形（<rect>）           ← 遮盖穿过的线
3. 色条（主节点顶部装饰线）
4. 所有文字（<text>）           ← 最顶层
```

**连接层级必须是严格的树形：**
- 中心 → 每个主节点（一级连线）
- 每个主节点 → 其子节点（二级连线）
- 禁止使用树干/脊柱统一连接，禁止连线跨层级

---

## 规则 5：叶子布局模式（四种可选风格）

子节点的排列方式有四种模式可选，所有模式均遵守扇区隔离和投影分离规则。

### 模式 A：方正网格 `grid`

2 列 × 3 行，整齐划一。适合技术文档、系统架构图。

```
┌───┬───┐
│ 0 │ 1 │
├───┼───┤
│ 2 │ 3 │
├───┼───┤
│ 4 │ 5 │
└───┴───┘
```

### 模式 B：弧形展开 `fan`

双弧线排列：内弧 3 个 + 外弧 3 个。叶子沿扇形弧线自然展开，更有「思维导图」的感觉。

```
    ╭──0──╮
   /  1   2  \
  (  主节点  )
   \  3   4  /
    ╰──5──╯
```

### 模式 C：径向层叠 `cascade`

叶子沿径向逐个向外排列，交替左右微偏。像一条蜿蜒的小路，适合流程型内容。

```
  主节点 ──→ 0
             └→ 1
               └→ 2
                 └→ 3
                   └→ 4
                     └→ 5
```

### 模式 D：有机微调 `organic`

基于 2×3 网格，每个叶子有 ±8px 的确定性微偏移。保留秩序感的同时打破绝对对齐，像手绘思维导图。

### 选择建议

| 场景 | 推荐模式 |
|------|---------|
| 技术架构、API 文档 | `grid` |
| 产品规划、头脑风暴 | `fan` |
| 流程说明、时间线 | `cascade` |
| 创意设计、个人笔记 | `organic` |

### 实现要点

所有模式共用同一套 `safeR_grid` + `edgeMidpoint` + `z-order` 管道，仅 `leafPositions(mode, ang, R_base, n)` 函数不同。

连线起点根据叶子在垂直方向的实际分布，沿主节点外边按比例分散：

```javascript
// 叶子在 tangential 方向的投影
const leafTan = leafPos.map(p => (p.cx - CX)*(-sinA) + (p.cy - CY)*cosA);
const t = (leafTan[i] - min) / (max - min); // 0~1 归一化
const spread = (t - 0.5) * sprLen;           // 映射到主节点外边
```

---

## 完整算法流程

```
输入：中心节点尺寸、N 个分支（每个含主节点 + M 个子节点）
输出：无重叠、边中点连接的 SVG 思维导图

1. 确定 N 个扇区角度：startAngle + i * (360/N)，i = 0..N-1
2. 固定主节点半径 R_main（推荐 220~260）
3. 对每个分支：
   a. 计算主节点位置：(CX + R_main*cos(ang), CY + R_main*sin(ang))
   b. 调用 safeR_grid() 计算该分支的安全 R_grid
   c. 在 (CX + R_grid*cos(ang), CY + R_grid*sin(ang)) 处放置子节点网格
   d. 子节点排列：2 列 × ceil(M/2) 行，gapX=16, gapY=16
4. 绘制所有连线（edgeMidpoint）：先 L1→L2，再 L2→L3
5. 绘制所有矩形
6. 绘制色条和文字
```

---

# 第三部分：快速 Prompt 模板

## 基础版（给新对话复制用）

> 请帮我生成一个 HTML 思维导图。配色用「极简石墨」色板。
> 要求：无紫色渐变、无霓虹色、无玻璃拟态。大面积留白，1px 实线边框，系统字体。
> 布局要求：中心放射状，矩形之间不能有任何重叠，线段必须连在矩形边的正中间。
> 子节点使用 2 列网格排列，用投影分离算法计算安全间距。

## 进阶版（带数据）

> 请根据以下数据生成 HTML 思维导图：[数据]
> 严格执行以下规则：
> 1. 扇区隔离：N 个分支各占 360/N 度
> 2. 投影分离：每个分支独立计算 safeR_grid
> 3. 边中点连接：使用 edgeMidpoint 而非射线交点
> 4. z-order：线→矩形→文字
> 配色用「极简石墨」色板。
