# 紧凑型

- order: 2

使用 `size="small"` 可以展示紧凑型的用户列表。

---

````jsx
import { UserList } from 'antd';

const users = [{
  key: '1',
  username: 'zhangsan',
  name: '张三',
  email: 'zhangsan@example.com',
  phone: '13800138001',
  status: 'active'
}, {
  key: '2',
  username: 'lisi',
  name: '李四',
  email: 'lisi@example.com',
  phone: '13800138002',
  status: 'active'
}];

ReactDOM.render(
  <UserList dataSource={users} size="small" />,
  document.getElementById('components-user-list-demo-small')
);
````
