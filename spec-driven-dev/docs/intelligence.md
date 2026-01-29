# 智能化能力规范 (Intelligence & Context Awareness)

本 Skill 具备环境感知能力，旨在根据项目上下文提供精准的架构建议和代码实现。

## 1. 技术栈探测 (Tech Stack Detection)
在启动 `Proposal` 阶段前，Skill 应主动扫描项目根目录，识别以下关键文件：

*   **Node.js**: `package.json` (识别 `dependencies`, `devDependencies`, `scripts`)
*   **Go**: `go.mod` (识别模块名和依赖库)
*   **Java**: `pom.xml` / `build.gradle`
*   **Rust**: `Cargo.toml`
*   **Infrastructure**: `Dockerfile`, `docker-compose.yml`, `k8s/`

## 2. 上下文注入 (Context Injection)
将探测结果总结为 `System Context`，在生成 Artifacts 时作为隐式输入：

> **[Context]**
> *   **Language**: TypeScript (Node.js v18)
> *   **Framework**: NestJS v9
> *   **ORM**: TypeORM (Postgres)
> *   **Test**: Jest

## 3. 决策适配 (Decision Adaptation)
根据上下文调整 SDD 各阶段的行为：

### Design 阶段适配
*   **Node.js (Express)**: 推荐 MVC 结构。
*   **Node.js (NestJS)**: 推荐 Module/Controller/Service 分层。
*   **Go (Gin)**: 推荐 Handler/Service/Repository 结构。

### Implementation 阶段适配
*   **依赖引用**: 生成代码时直接使用已识别的包名（如 `import ... from 'lodash'`）。
*   **风格统一**: 遵循项目现有的 ESLint/Prettier 配置。

### Verification 阶段适配
*   **测试命令**: 自动识别并使用 `npm test`, `go test`, `mvn test` 等正确命令。
