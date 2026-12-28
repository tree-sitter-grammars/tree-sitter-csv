const root = require("path").join(__dirname, "..", "..");

module.exports =
  typeof process.versions.bun === "string"
    // Support `bun build --compile` by being statically analyzable enough to find the .node file at build-time
    ? require(`../../prebuilds/${process.platform}-${process.arch}/tree-sitter-csv.node`)
    : require("node-gyp-build")(root);

try {
  module.exports.csv.nodeTypeInfo = require("../../csv/src/node-types.json");
  module.exports.psv.nodeTypeInfo = require("../../psv/src/node-types.json");
  module.exports.tsv.nodeTypeInfo = require("../../tsv/src/node-types.json");
} catch (_) {}
