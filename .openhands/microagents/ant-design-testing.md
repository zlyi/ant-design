---
name: ant-design-testing
type: knowledge
version: 1.0.0
agent: CodeActAgent
triggers: []
---

# Ant Design Testing Microagent

This microagent is designed to assist with testing operations specifically for the Ant Design component library.

## Purpose

This microagent provides specialized capabilities for:
- Ant Design component testing
- UI component test execution and analysis
- React component testing best practices
- Test-driven development for design systems

## Capabilities

- Execute Ant Design test suites
- Analyze component test results
- Provide testing recommendations for React components
- Support Jest, Enzyme, and React Testing Library
- Help debug component rendering and behavior issues
- Assist with snapshot testing for UI components

## Usage

This microagent can assist with:
1. Running component test suites (`npm test`, `yarn test`)
2. Interpreting test outputs for React components
3. Suggesting improvements for component tests
4. Debugging component test failures
5. Setting up testing environments for UI components
6. Creating test cases for new Ant Design components

## Ant Design Specific Features

- Component prop testing strategies
- Theme and styling test approaches
- Accessibility testing for components
- Cross-browser compatibility testing
- Performance testing for component libraries

## Examples

Ant Design specific test execution:
```bash
# Run all tests
npm test

# Run tests for specific component
npm test -- --testNamePattern="Button"

# Run tests in watch mode
npm test -- --watch

# Generate coverage report
npm test -- --coverage
```

Component testing patterns:
- Test component rendering with different props
- Verify event handlers and callbacks
- Test component accessibility features
- Validate theme integration
- Check responsive behavior

## Notes

This microagent provides testing support specifically tailored for the Ant Design component library and React-based UI components. It can be activated manually when testing assistance is needed for component development and maintenance.