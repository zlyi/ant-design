import React from 'react';
import Table from '../table';
import Icon from '../icon';
import Button from '../button';
import objectAssign from 'object-assign';

let UserList = React.createClass({
  getDefaultProps() {
    return {
      prefixCls: 'ant-user-list',
      size: 'default',
      showActions: true,
      onEdit: function() {},
      onDelete: function() {},
      onView: function() {},
    };
  },

  propTypes: {
    dataSource: React.PropTypes.array,
    size: React.PropTypes.oneOf(['default', 'small']),
    showActions: React.PropTypes.bool,
    onEdit: React.PropTypes.func,
    onDelete: React.PropTypes.func,
    onView: React.PropTypes.func,
    columns: React.PropTypes.array,
  },

  getDefaultColumns() {
    let columns = [{
      title: '用户名',
      dataIndex: 'username',
      key: 'username',
    }, {
      title: '姓名',
      dataIndex: 'name',
      key: 'name',
    }, {
      title: '邮箱',
      dataIndex: 'email',
      key: 'email',
    }, {
      title: '手机',
      dataIndex: 'phone',
      key: 'phone',
    }, {
      title: '状态',
      dataIndex: 'status',
      key: 'status',
      render: (text) => {
        if (text === 'active') {
          return <span className="ant-user-list-status-active">启用</span>;
        } else {
          return <span className="ant-user-list-status-inactive">禁用</span>;
        }
      }
    }];

    if (this.props.showActions) {
      columns.push({
        title: '操作',
        key: 'action',
        render: (text, record) => {
          return (
            <span>
              <a onClick={this.props.onView.bind(this, record)}>查看</a>
              <span className="ant-divider"></span>
              <a onClick={this.props.onEdit.bind(this, record)}>编辑</a>
              <span className="ant-divider"></span>
              <a onClick={this.props.onDelete.bind(this, record)}>删除</a>
            </span>
          );
        }
      });
    }

    return columns;
  },

  render() {
    let columns = this.props.columns || this.getDefaultColumns();
    let tableProps = objectAssign({}, this.props, {
      columns: columns,
    });
    delete tableProps.showActions;
    delete tableProps.onEdit;
    delete tableProps.onDelete;
    delete tableProps.onView;

    return (
      <div className={this.props.prefixCls}>
        <Table {...tableProps} />
      </div>
    );
  }
});

export default UserList;
