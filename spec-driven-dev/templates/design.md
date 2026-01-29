# 技术设计 (Design): [功能名称]

## 1. 架构概览 (Architecture Overview)
> 宏观视角的系统架构变化。
*   **涉及组件**: [列出受影响的服务/模块]
*   **数据流向**: [User] -> [API] -> [Service] -> [DB]
*   **依赖关系**: [外部服务/库]

## 2. 数据模型 (Data Models)
> 定义核心数据结构或数据库 Schema 变更。
```ts
// 示例: TypeScript Interface 或 SQL DDL
interface User {
  id: string;       // UUID
  username: string; // Unique
  status: 'active' | 'suspended';
}
```

## 3. 接口设计 (API Design)
> 定义组件间或对外的接口契约 (Contract)。
*   **API 1**: `POST /api/v1/resources`
    *   **Request**: `{ name: string }`
    *   **Response**: `{ id: string }`
    *   **Error**: `400 Bad Request`

## 4. 核心流程 (Core Flows)
> 关键业务逻辑的时序图或伪代码。
1.  用户发起请求
2.  服务校验权限
3.  ...

## 5. 实现细节 (Implementation Details)
*   **安全性 (Security)**: [鉴权、数据脱敏、防注入...]
*   **性能 (Performance)**: [缓存策略、索引优化、并发处理...]
*   **错误处理 (Error Handling)**: [重试机制、降级策略、错误日志...]
*   **兼容性 (Compatibility)**: [是否破坏现有功能？如何迁移数据？]

## 6. 替代方案 (Alternatives Considered)
> 记录被否决的方案及其原因。
*   **方案 A**: [描述] -> **否决原因**: [太复杂/性能差...]
