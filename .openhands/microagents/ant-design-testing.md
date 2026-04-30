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
- Support Jest with React TestUtils (as used in this repository)
- Help debug component rendering and behavior issues
- Assist with component testing patterns for Ant Design v0.10.x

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
# Run all tests (includes linting and Jest)
npm test

# Run only Jest tests
npm run jest

# Run linting only
npm run lint

# Run webpack build
npm run webpack
```

Component testing patterns (using React TestUtils):
- Test component rendering with different props using `TestUtils.renderIntoDocument()`
- Verify DOM structure with `TestUtils.findRenderedDOMComponentWithTag()`
- Test component className and type attributes
- Validate component behavior and state changes
- Use `jest.dontMock()` to unmock components being tested

## Notes

This microagent provides testing support specifically tailored for the Ant Design component library and React-based UI components. It can be activated manually when testing assistance is needed for component development and maintenance.
