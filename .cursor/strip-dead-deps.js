// Removes devDependencies whose upstream git repos were deleted (GitHub 404),
// so `npm install` can complete. These are lint-only tools and are not needed to
// run the dev server, build the demos with webpack, or run the jest tests.
//
// This rewrites package.json in place; .cursor/install.sh restores the committed
// version immediately after `npm install` finishes.
var fs = require('fs');
var path = require('path');

var pkgPath = path.join(__dirname, '..', 'package.json');
var pkg = JSON.parse(fs.readFileSync(pkgPath, 'utf8'));

var DEAD = ['eslint-plugin-markdown', 'lesshint'];
DEAD.forEach(function (name) {
  if (pkg.devDependencies && pkg.devDependencies[name]) {
    delete pkg.devDependencies[name];
    console.log('stripped dead dependency: ' + name);
  }
});

fs.writeFileSync(pkgPath, JSON.stringify(pkg, null, 2) + '\n', 'utf8');
