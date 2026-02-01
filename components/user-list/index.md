# UserList

- category: Components
- chinese: 用户列表
- type: 展示
- cols: 1

---

用户列表组件，用于展示用户信息列表。

## 何时使用

- 当需要展示用户列表数据时；
- 当需要对用户进行查看、编辑、删除等操作时；
- 当需要支持用户数据的分页、排序和筛选时。

## 如何使用

UserList 基于 Table 组件封装，提供了开箱即用的用户列表展示功能。

```jsx
import { UserList } from 'antd';

const users = [{
  key: '1',
  username: 'zhangsan',
  name: '张三',
  email: 'zhangsan@example.com',
  phone: '13800138001',
  status: 'active'
}];

<UserList dataSource={users} />
```

## API

### UserList

| 参数        | 说明                     | 类型            | 可选值              | 默认值  |
|-------------|--------------------------|-----------------|---------------------|---------|
| dataSource  | 用户数据源               | Array           |                     | []      |
| size        | 表格大小                 | String          | `default` or `small`| default |
| showActions | 是否显示操作列           | Boolean         |                     | true    |
| columns     | 自定义列配置             | Array           |                     | 默认列  |
| pagination  | 分页器配置               | Object          |                     |         |
| onView      | 查看按钮点击回调         | Function(record)|                     |         |
| onEdit      | 编辑按钮点击回调         | Function(record)|                     |         |
| onDelete    | 删除按钮点击回调         | Function(record)|                     |         |

### 默认列

| 字段       | 说明       |
|------------|------------|
| username   | 用户名     |
| name       | 姓名       |
| email      | 邮箱       |
| phone      | 手机       |
| status     | 状态       |

### status 状态值

| 值       | 说明       |
|----------|------------|
| active   | 启用       |
| inactive | 禁用       |
