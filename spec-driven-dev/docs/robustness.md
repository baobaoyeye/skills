# 健壮性与通信协议 (Robustness & Protocol)

为了确保 Skill 与底层脚本 (`init.ps1`, `init.sh`) 之间的可靠通信，定义以下结构化协议。

## 1. 通信协议 (Protocol Definition)
脚本输出必须包含机器可读的 Tags，格式为：
`[SDD:<MODULE>:<STATUS>] <Payload>`

### 状态码定义 (Status Codes)

| Tag | 含义 | Skill 行为 |
| :--- | :--- | :--- |
| `[SDD:ENV:OK]` | 环境检查通过 | 进入 **Auto Mode** (使用 OpenSpec CLI) |
| `[SDD:ENV:MISSING_NODE]` | 缺少 Node.js | 进入 **Manual Mode** (源码参考模式) |
| `[SDD:ENV:MISSING_NPM]` | 缺少 NPM | 进入 **Manual Mode** |
| `[SDD:BUILD:SUCCESS]` | 构建成功 | 继续执行 |
| `[SDD:BUILD:FAIL]` | 构建失败 | 提示用户并降级运行 |

## 2. 异常处理策略 (Exception Handling)

### 模式降级 (Mode Degradation)
当收到 `[SDD:ENV:MISSING_*]` 信号时：
1.  **Notify**: 告知用户“检测到环境缺失，已切换至手动模式”。
2.  **Fallback**: 不再尝试调用 CLI，而是直接读取 `templates/` 并指导用户手动创建文件。

### 自愈尝试 (Self-Healing)
脚本内部应包含简单的重试逻辑：
*   **Network Retry**: `npm install` 失败时尝试重试或切换源。
*   **Permission Fix**: 遇到权限错误时提示用户使用 `sudo` (Linux/macOS) 或管理员权限 (Windows)。

## 3. 用户反馈 (Feedback Loop)
如果发生未定义的错误，Skill 应提示用户检查 `.trae/skills/spec-driven-dev/scripts/logs/` 下的详细日志。
