# 自定义列

- order: 1

通过 `columns` 属性自定义表格列。

---

````jsx
import { UserList, Tag } from 'antd';

const users = [{
  key: '1',
  username: 'zhangsan',
  name: '张三',
  department: '技术部',
  role: 'admin',
  createTime: '2024-01-15'
}, {
  key: '2',
  username: 'lisi',
  name: '李四',
  department: '产品部',
  role: 'user',
  createTime: '2024-02-20'
}, {
  key: '3',
  username: 'wangwu',
  name: '王五',
  department: '运营部',
  role: 'user',
  createTime: '2024-03-10'
}];

const columns = [{
  title: '用户名',
  dataIndex: 'username',
  key: 'username',
}, {
  title: '姓名',
  dataIndex: 'name',
  key: 'name',
}, {
  title: '部门',
  dataIndex: 'department',
  key: 'department',
}, {
  title: '角色',
  dataIndex: 'role',
  key: 'role',
  render: function(text) {
    if (text === 'admin') {
      return <Tag color="red">管理员</Tag>;
    }
    return <Tag color="blue">普通用户</Tag>;
  }
}, {
  title: '创建时间',
  dataIndex: 'createTime',
  key: 'createTime',
}];

ReactDOM.render(
  <UserList
    dataSource={users}
    columns={columns}
    showActions={false}
  />,
  document.getElementById('components-user-list-demo-custom-columns')
);
````
