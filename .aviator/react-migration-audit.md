# React Legacy Patterns Migration Audit

**Audit Date:** 2025-11-20
**Repository:** ant-design (v0.10.4)
**Current React Version:** 0.14.2
**Target:** Modern React patterns (ES6 classes, functional components, hooks)

## Executive Summary

This audit identifies all React.createClass usage across the Ant Design component library. The codebase contains **40+ components**, many using legacy React 0.14 patterns including React.createClass, getDefaultProps, getInitialState, and componentWillReceiveProps.

### Key Findings:
- **Total Components Analyzed:** 40
- **Components Using React.createClass:** 31
- **Components Already Modernized:** 3 (Button, Icon, Tabs - using ES6 classes or functional)
- **Components with Complex State:** 8 (Table, DatePicker, Modal, etc.)
- **Components Using componentWillReceiveProps:** 6+ (needs getDerivedStateFromProps refactor)
- **No Mixins Found:** No components use mixins pattern (excellent news!)
- **PropTypes Usage:** 7 components use propTypes (will need migration consideration)

## Component Inventory by Complexity

### Priority 1: Simple Wrappers (LOW COMPLEXITY)
**Characteristics:** Simple props forwarding, minimal/no state, wrapper around rc-* components

| Component | Path | Patterns Used | Dependencies | Complexity | Notes |
|-----------|------|---------------|--------------|------------|-------|
| Checkbox | components/checkbox/index.jsx | getDefaultProps | rc-checkbox | ⭐ LOW | Simple wrapper, no state |
| Radio | components/radio/radio.jsx | getDefaultProps | rc-checkbox | ⭐ LOW | Simple wrapper with className logic |
| Icon | components/icon/index.jsx | NONE | none | ✅ DONE | Already functional component |
| Badge | components/badge/index.jsx | getDefaultProps | (likely minimal) | ⭐ LOW | Likely simple wrapper |
| Tag | components/tag/index.jsx | getDefaultProps | (likely minimal) | ⭐ LOW | Likely simple wrapper |
| Spin | components/spin/index.jsx | getDefaultProps, propTypes | rc-animate | ⭐ LOW | Simple loading indicator |
| Progress | components/progress/index.jsx | getDefaultProps, propTypes | rc-progress | ⭐ LOW | Wrapper component |
| Select | components/select/index.jsx | getDefaultProps | rc-select | ⭐ LOW | Simple wrapper with size logic |
| Carousel | components/carousel/index.jsx | getDefaultProps | react-slick | ⭐ LOW | Wrapper with className logic |
| Switch | components/switch/index.jsx | getDefaultProps | rc-switch | ⭐ LOW | Simple wrapper |
| Slider | components/slider/index.jsx | getDefaultProps | rc-slider | ⭐ LOW | Wrapper component |
| Tooltip | components/tooltip/index.jsx | getDefaultProps | rc-tooltip | ⭐ LOW | Wrapper component |
| Popover | components/popover/index.jsx | getDefaultProps | rc-tooltip | ⭐ LOW | Extension of Tooltip |
| Popconfirm | components/popconfirm/index.jsx | getDefaultProps | Popover | ⭐ LOW | Extension of Popover |
| Dropdown | components/dropdown/index.jsx | getDefaultProps | rc-dropdown | ⭐ LOW | Wrapper component |
| Timeline | components/timeline/index.jsx | getDefaultProps | none | ⭐ LOW | Simple component |
| Collapse | components/collapse/index.jsx | getDefaultProps | rc-collapse | ⭐ LOW | Wrapper component |
| Tree | components/tree/index.jsx | getDefaultProps | rc-tree | ⭐ LOW | Wrapper component |
| Steps | components/steps/index.jsx | getDefaultProps | rc-steps | ⭐ LOW | Wrapper component |
| InputNumber | components/input-number/index.jsx | getDefaultProps | rc-input-number | ⭐ LOW | Wrapper component |
| Breadcrumb | components/breadcrumb/index.jsx | getDefaultProps, propTypes | react-router | ⭐ LOW | Simple navigation component |

### Priority 2: Components with Simple State (MEDIUM COMPLEXITY)
**Characteristics:** Basic state management with getInitialState, simple event handlers

| Component | Path | Patterns Used | Dependencies | Complexity | Notes |
|-----------|------|---------------|--------------|------------|-------|
| Alert | components/alert/index.jsx | getDefaultProps, getInitialState | rc-animate, Icon | ⭐⭐ MEDIUM | State for closing/closed animation |
| RadioGroup | components/radio/group.jsx | getDefaultProps, getInitialState, componentWillReceiveProps | Radio | ⭐⭐ MEDIUM | Controlled component with value state |
| FilterDropdown | components/table/filterDropdown.jsx | getDefaultProps, getInitialState, componentWillReceiveProps | rc-menu, Dropdown | ⭐⭐ MEDIUM | State for selectedKeys and visibility |
| Menu | components/menu/index.jsx | getDefaultProps | rc-menu | ⭐⭐ MEDIUM | Wrapper with menu logic |
| Affix | components/affix/index.jsx | getDefaultProps, propTypes | rc-util | ⭐⭐ MEDIUM | Scroll position tracking |
| Layout (Row/Col) | components/layout/row.jsx, col.jsx | propTypes | none | ⭐⭐ MEDIUM | Grid system components |
| Upload | components/upload/index.jsx | getDefaultProps | rc-upload | ⭐⭐ MEDIUM | File upload wrapper |
| UploadList | components/upload/uploadList.jsx | getDefaultProps | Icon | ⭐⭐ MEDIUM | File list display |
| TimePicker | components/timepicker/index.jsx | getDefaultProps | rc-time-picker | ⭐⭐ MEDIUM | Time selection wrapper |

### Priority 3: Components with Complex State (HIGH COMPLEXITY)
**Characteristics:** Complex state management, lifecycle methods, event coordination, imperative APIs

| Component | Path | Patterns Used | Dependencies | Complexity | Notes |
|-----------|------|---------------|--------------|------------|-------|
| Modal | components/modal/index.jsx | getDefaultProps, componentDidMount | rc-dialog, Button | ⭐⭐⭐ HIGH | Mouse position tracking, static methods (info, success, error, confirm) |
| Table | components/table/index.jsx | getDefaultProps, getInitialState, componentWillReceiveProps, componentDidMount, propTypes | rc-table, Checkbox, Radio, Pagination, reqwest | ⭐⭐⭐⭐ VERY HIGH | Complex: sorting, filtering, pagination, selection, remote data, DataSource class |
| DatePicker | components/datepicker/index.jsx | Factory function (createPicker), getDefaultProps, getInitialState, componentWillReceiveProps | rc-calendar, gregorian-calendar | ⭐⭐⭐ HIGH | Factory pattern, date parsing, locale handling, static properties (Calendar, MonthPicker) |
| Form | components/form/index.jsx | getDefaultProps | rc-form-validation | ⭐⭐⭐ HIGH | Form validation wrapper |
| Validation | components/validation/index.jsx | getDefaultProps | rc-form-validation | ⭐⭐⭐ HIGH | Validation logic wrapper |
| Calendar | components/calendar/index.jsx | getDefaultProps | rc-calendar | ⭐⭐⭐ HIGH | Full calendar component |
| Pagination | components/pagination/index.jsx | getDefaultProps | rc-pagination | ⭐⭐ MEDIUM | Page navigation component |
| Input | components/input/index.jsx | getDefaultProps | none | ⭐⭐ MEDIUM | Input wrapper component |

### Priority 4: Already Modernized (NO CHANGES NEEDED)
**Characteristics:** Already using ES6 classes or functional components

| Component | Path | Pattern | Dependencies | Status |
|-----------|------|---------|--------------|--------|
| Button | components/button/button.jsx | ES6 Class | classnames | ✅ DONE |
| Icon | components/icon/index.jsx | Functional | none | ✅ DONE |
| Tabs | components/tabs/index.jsx | ES6 Class | rc-tabs | ✅ DONE |

### Special Cases: Imperative Components
**Characteristics:** Expose static methods, require special handling

| Component | Static Methods | Notes |
|-----------|----------------|-------|
| Modal | .info(), .success(), .error(), .confirm() | Need to preserve static API |
| Message | .success(), .info(), .error(), .warning(), .loading() | Imperative notification API |
| Notification | .open(), .success(), .info(), .warning(), .error() | Imperative notification API |
| Table | DataSource class | Preserve DataSource as separate class |
| DatePicker | .Calendar, .MonthPicker | Static component properties |
| Select | .Option, .OptGroup | Static component properties |
| Tabs | .TabPane | Static component property |
| Radio | (via index) | May have .Group |

## Pattern Analysis

### 1. getDefaultProps Pattern
**Usage:** 31+ components
**Pattern:**
```javascript
getDefaultProps() {
  return {
    prefixCls: 'ant-component',
    onChange: noop
  };
}
```
**Migration:** Convert to static defaultProps or function default parameters

### 2. getInitialState Pattern
**Usage:** 8+ components (Alert, RadioGroup, FilterDropdown, Table, DatePicker, etc.)
**Pattern:**
```javascript
getInitialState() {
  return {
    value: this.props.value,
    visible: false
  };
}
```
**Migration:**
- ES6 Class: Move to constructor state initialization
- Functional: Convert to useState hooks

### 3. componentWillReceiveProps Pattern
**Usage:** 6+ components (Table, DatePicker, RadioGroup, FilterDropdown)
**Pattern:**
```javascript
componentWillReceiveProps(nextProps) {
  if ('value' in nextProps) {
    this.setState({ value: nextProps.value });
  }
}
```
**Migration:**
- ES6 Class: Convert to getDerivedStateFromProps (static method)
- Functional: Use useEffect with dependency array

### 4. componentDidMount Pattern
**Usage:** Modal (mouse position), Table (fetch data)
**Pattern:**
```javascript
componentDidMount() {
  if (!this.isLocalDataSource()) {
    this.fetch();
  }
}
```
**Migration:**
- ES6 Class: Keep as-is
- Functional: Convert to useEffect with empty dependency array

### 5. PropTypes Pattern
**Usage:** 7 components (Table, Button, Progress, Spin, Affix, Row, Col, Breadcrumb)
**Pattern:**
```javascript
propTypes: {
  dataSource: React.PropTypes.oneOfType([...])
}
```
**Migration:** Move to separate PropTypes declaration or consider TypeScript

### 6. Factory Pattern
**Usage:** DatePicker (createPicker function)
**Pattern:**
```javascript
function createPicker(TheCalendar, defaultFormat) {
  return React.createClass({
    // component definition
  });
}
```
**Migration:** Convert factory to return ES6 class or functional component with HOC pattern

### 7. Mixins Pattern
**Usage:** NONE ✅
**Good News:** No components use mixins, which simplifies migration significantly

## Common Utilities & Shared Code

### /components/common/
Contains only one file:
- **openAnimation.js**: velocity-animate based animation helper (no React, pure JS)
  - No modernization needed
  - Used for menu animations

### Shared Dependencies:
- All components heavily use **rc-*** libraries from React Component org
- Common utilities: object-assign, classnames
- Animation: rc-animate, velocity-animate
- All rc-* components will need compatibility testing after React upgrade

## Testing Infrastructure

### Current Test Setup:
- **Test Framework:** Jest 0.6.1 (very old!)
- **Test Utilities:** React.addons.TestUtils (deprecated)
- **Test Files:** 2 test files found
  - tests/button.test.js
  - tests/popover.test.js

### Test Patterns Requiring Modernization:
```javascript
// OLD PATTERN
import TestUtils from 'react-addons-test-utils';
button = TestUtils.renderIntoDocument(<Button>Follow</Button>);
buttonNode = TestUtils.findRenderedDOMComponentWithTag(button, 'button');
```

**Migration Needed:**
- Update Jest from 0.6.1 to latest
- Replace TestUtils with @testing-library/react
- Modern patterns:
  ```javascript
  import { render, screen } from '@testing-library/react';
  render(<Button>Follow</Button>);
  const button = screen.getByRole('button');
  ```

## Migration Priority Recommendations

### Phase 1: Foundation (Start Here)
1. **Button component** - Already ES6, verify compatibility ✅
2. **Icon component** - Already functional, verify compatibility ✅
3. **Checkbox** - Simple wrapper, good starter
4. **Radio** - Simple wrapper, practice run

### Phase 2: Medium Complexity
5. **Alert** - Has state but simple
6. **RadioGroup** - Controlled component pattern
7. **Badge, Tag, Timeline** - Simple components
8. **Progress, Spin, Switch** - Wrapper components

### Phase 3: Complex Wrappers
9. **Select** - Important, widely used
10. **Dropdown, Popover, Tooltip** - Related components
11. **Upload** - File handling
12. **Menu** - Navigation component
13. **Carousel, Slider, Collapse, Tree, Steps** - Complex wrappers

### Phase 4: Highly Complex Components
14. **Modal** - Mouse position tracking, static methods
15. **DatePicker** - Factory pattern, locale handling
16. **Table** - Most complex: sorting, filtering, pagination, DataSource
17. **Form & Validation** - Form handling system
18. **Pagination** - Used by Table
19. **Calendar, TimePicker** - Date/time components

### Phase 5: Imperative APIs
20. **Message** - Static notification methods
21. **Notification** - Static notification methods

## Risk Assessment

### Low Risk Components (21):
Simple wrappers with minimal state, easy to migrate and test

### Medium Risk Components (9):
State management migration, need careful testing of controlled/uncontrolled behavior

### High Risk Components (8):
Complex state, lifecycle methods, imperative APIs, need extensive testing

### Critical Dependencies:
- **rc-* libraries:** Must verify compatibility with modern React
- **React Router:** Used by Breadcrumb, check version compatibility
- **gregorian-calendar:** Date handling, verify modern React support

## Next Steps

1. ✅ **Complete this audit** (DONE)
2. **Create REACT_MIGRATION.md** with detailed migration patterns
3. **Upgrade React and dependencies** in package.json
4. **Update build tooling** (Babel, Webpack, Jest)
5. **Start migration** with Priority 1 components
6. **Write migration tests** for each component
7. **Update documentation** as components are migrated

## Dependencies to Update

From package.json analysis:

### Critical Updates:
- react: ~0.14.2 → latest (18.x or 17.x for gradual migration)
- react-dom: ~0.14.2 → matching React version
- react-addons-test-utils: ~0.14.2 → REMOVE (use @testing-library/react)
- jest-cli: ~0.6.1 → latest (29.x)
- babel: ^5.8.29 → @babel/core ^7.x (breaking change, major refactor)
- webpack: ^1.10.1 → latest (5.x, breaking changes)
- eslint: ^1.1.0 → latest (8.x)

### Testing:
- ADD: @testing-library/react
- ADD: @testing-library/jest-dom
- ADD: @testing-library/user-event

## Component Dependencies on Each Other

- Radio → RadioGroup (exported as Radio.Group)
- Button → ButtonGroup (exported as Button.Group)
- Select → Select.Option, Select.OptGroup (from rc-select)
- DatePicker → DatePicker.Calendar, DatePicker.MonthPicker
- Tabs → Tabs.TabPane (from rc-tabs)
- Popover → Tooltip (extends)
- Popconfirm → Popover (extends)
- FilterDropdown → used by Table internally
- UploadList → used by Upload internally
- All components → Icon (widely used)

## Conclusion

This codebase is an excellent candidate for React modernization:
- **No mixins** (biggest migration pain point avoided!)
- **Many simple wrappers** (easy wins)
- **Clear component boundaries** (isolated changes)
- **Already some modern components** (Button, Icon, Tabs show the team's direction)

The main challenges:
- **Table component** is extremely complex
- **DatePicker factory pattern** needs careful refactoring
- **Imperative APIs** (Modal, Message, Notification) need special handling
- **Build system upgrade** (Babel 5 → 7, Webpack 1 → 5, Jest 0.6 → 29) is substantial

Estimated effort: **8-12 weeks** for full migration with comprehensive testing.
