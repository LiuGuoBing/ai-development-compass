# T12 API 接口文档

## 0A. 契约与兼容性

| 项目 | 内容 |
|---|---|
| 契约来源 / 文件路径 | 本文档 V1.0；后续项目可提供等价 OpenAPI 契约 |
| 契约版本 | V1.0 |
| 调用方 | MVP 前端页面、测试人员、后续通知服务 |
| 本次变更类型 | 新增 |
| 兼容策略 | MVP 首版；新增状态或字段时保持兼容并同步调用方 |
| 必须同步对象 | 前端列表 / 详情 / 审批页、状态字典、Mock（如启用）、测试和项目主控 |

破坏性变更包括删除字段、修改字段类型或语义、收紧校验、变更错误码、改变状态值或状态机。未完成兼容性确认不得发布。

## 1. 接口列表

| 接口编号 | 接口名称 | 方法 | 路径 | 说明 |
|---|---|---|---|---|
| API-001 | 查询订单申请列表 | GET | `/api/order-approvals` | 查询列表和筛选 |
| API-002 | 查询订单申请详情 | GET | `/api/order-approvals/{id}` | 查询详情和审批历史 |
| API-003 | 创建订单申请 | POST | `/api/order-approvals` | 创建草稿 |
| API-004 | 提交审批 | POST | `/api/order-approvals/{id}/submit` | 提交审批 |
| API-005 | 审批处理 | POST | `/api/order-approvals/{id}/approve` | 通过 / 驳回 / 退回补充 |
| API-006 | 财务确认 | POST | `/api/order-approvals/{id}/finance-confirm` | 确认生效 |

## 1A. 状态字典与展示约定

订单审批状态统一使用字典键 `ORDER_APPROVAL_STATUS`。`status` 返回稳定机器值，`statusLabel` 返回对应中文展示名；列表、详情、审批历史和导出均使用该映射，不允许页面自行硬编码状态中文名。

| 字段 | 字典键 | 状态值示例 | 中文展示名示例 | 展示来源 | 兼容说明 |
|---|---|---|---|---|---|
| status / statusLabel | ORDER_APPROVAL_STATUS | `pending_approval` | 待审批 | 接口返回 | 新增值必须先补齐字典、页面、日志和测试 |

## 2. 接口详情

### API-005

| 项目 | 内容 |
|---|---|
| 接口名称 | 审批处理 |
| 请求方法 | POST |
| 请求路径 | `/api/order-approvals/{id}/approve` |
| 鉴权要求 | 审批人角色，且单据在本人审批池中 |

#### 请求参数

| 参数 | 类型 | 是否必填 | 说明 | 校验 |
|---|---|---|---|---|
| id | string | 是 | 单据 ID | 必须存在 |
| action | string | 是 | `approve` / `reject` / `return` | 枚举值受控 |
| comment | string | 否 | 审批意见 | 长度 <= 500 |

#### 响应参数

| 字段 | 类型 | 说明 |
|---|---|---|
| id | string | 单据 ID |
| status | string | 最新状态稳定值，例如 `pending_finance` |
| statusLabel | string | 最新状态中文展示名，例如“待财务确认” |
| updated_at | string | 更新时间 |

#### 错误码

| 错误码 | 场景 | 提示 |
|---|---|---|
| ORDER_002 | 状态冲突 | 当前状态已变化，请刷新后重试 |
| ORDER_004 | 无审批权限 | 当前用户无权审批该单据 |
