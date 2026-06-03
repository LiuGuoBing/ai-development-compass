# T12 API 接口文档

## 1. 接口列表

| 接口编号 | 接口名称 | 方法 | 路径 | 说明 |
|---|---|---|---|---|
| API-001 | 查询订单申请列表 | GET | `/api/order-approvals` | 查询列表和筛选 |
| API-002 | 查询订单申请详情 | GET | `/api/order-approvals/{id}` | 查询详情和审批历史 |
| API-003 | 创建订单申请 | POST | `/api/order-approvals` | 创建草稿 |
| API-004 | 提交审批 | POST | `/api/order-approvals/{id}/submit` | 提交审批 |
| API-005 | 审批处理 | POST | `/api/order-approvals/{id}/approve` | 通过 / 驳回 / 退回补充 |
| API-006 | 财务确认 | POST | `/api/order-approvals/{id}/finance-confirm` | 确认生效 |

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
| status | string | 最新状态 |
| updated_at | string | 更新时间 |

#### 错误码

| 错误码 | 场景 | 提示 |
|---|---|---|
| ORDER_002 | 状态冲突 | 当前状态已变化，请刷新后重试 |
| ORDER_004 | 无审批权限 | 当前用户无权审批该单据 |
