## 1. 架构设计

```mermaid
graph TD
    A["前端 React + TypeScript"] --> B["组件层"]
    B --> C["页面组件"]
    B --> D["UI 组件"]
    B --> E["动画效果"]
    A --> F["样式层"]
    F --> G["Tailwind CSS"]
    F --> H["自定义动画"]
```

## 2. 技术描述
- **前端**：React@18 + TypeScript + Tailwind CSS + Vite
- **初始化工具**：Vite
- **后端**：无需后端
- **数据库**：无需数据库，使用 mock 数据

## 3. 路由定义
| 路由 | 用途 |
|-------|---------|
| / | 首页 |

## 4. 文件结构
```
src/
├── components/
│   ├── Navbar.tsx        # 导航栏组件
│   ├── Hero.tsx          # 英雄区域组件
│   ├── AttractionCard.tsx # 景点卡片组件
│   └── Footer.tsx        # 页脚组件
├── pages/
│   └── Home.tsx          # 首页
├── utils/
│   └── animations.ts     # 动画工具函数
├── App.tsx
└── main.tsx
```

## 5. 核心技术实现
- **视频背景**：使用 HTML5 video 标签，添加 CSS 滤镜增强清晰度和运动效果
- **赛博朋克风格**：使用 Tailwind 配置自定义颜色和渐变
- **动画效果**：CSS 关键帧动画、React 过渡动画
- **玻璃拟态**：backdrop-filter 实现毛玻璃效果
