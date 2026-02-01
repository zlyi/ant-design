# 基本用法

- order: 0

简单的用户列表，展示用户的基本信息及操作按钮。

---

````jsx
import { UserList, message } from 'antd';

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
}, {
  key: '3',
  username: 'wangwu',
  name: '王五',
  email: 'wangwu@example.com',
  phone: '13800138003',
  status: 'inactive'
}];

function handleView(record) {
  message.info('查看用户: ' + record.name);
}

function handleEdit(record) {
  message.info('编辑用户: ' + record.name);
}

function handleDelete(record) {
  message.info('删除用户: ' + record.name);
}

ReactDOM.render(
  <UserList
    dataSource={users}
    onView={handleView}
    onEdit={handleEdit}
    onDelete={handleDelete}
  />,
  document.getElementById('components-user-list-demo-basic')
);
````
