<div align="center">
  <h1>知渊 ZhiYuan</h1>
  <p>智能知识平台 — 深度检索，精准回答，一切以文档为本。</p>
</div>

---

## 功能

- **DeepDoc 文档解析** — PDF/Word/Excel/PPT/图片，精准提取布局、表格、标题层级
- **混合检索** — BM25 + 向量 + GraphRAG + RRF 融合 + 重排序
- **智能切片** — 基于 ML 的文档切片，识别标题层级、表格结构、问答对
- **Agent 工作流** — 拖拽式组件编排，ReAct 循环，MCP 协议
- **多模型支持** — DeepSeek / OpenAI / 通义千问 / 智谱等 50+ 提供商
- **多租户** — RBAC 权限、团队协作、API 管理

## 快速开始

```bash
# 1. 克隆
git clone https://github.com/mernsu/ZhiYuan.git
cd ZhiYuan

# 2. 构建镜像（自动拉取基础镜像）
docker build -f Dockerfile.custom -t zhiyuan:v1.0 .

# 3. 配置 API Key
cp docker/.env.example docker/.env
# 编辑 docker/.env，填入模型 API Key

# 4. 启动
cd docker && docker compose up -d

# 5. 访问
open http://localhost
```

## 系统架构

```
前端 (React + Ant Design + UmiJS)
  ↓ REST API (Flask)
核心 RAG 引擎
  ├── DeepDoc 文档解析（自研布局分析 + OCR）
  ├── Huqie 分词器（自研 trie + 正反向最大匹配 + DFS 消歧）
  ├── 混合检索（ES / Infinity / OpenSearch）
  ├── Agent 引擎（14 个组件 + MCP + ReAct）
  └── LLM 抽象层（50+ 提供商）
  ↓
基础设施 (MySQL + Redis + MinIO + Elasticsearch)
```

## 技术栈

| 层 | 技术 |
|------|------|
| 前端 | React 18、Ant Design 5、UmiJS 4、TailwindCSS |
| 后端 | Python 3.10、Flask、Peewee |
| 存储 | MySQL、Redis、MinIO、Elasticsearch / Infinity |
| LLM | OpenAI / DeepSeek / 通义千问 / 智谱 等 50+ |
| 部署 | Docker Compose、Nginx |

## License

Apache 2.0 © 2026 Mernsu
