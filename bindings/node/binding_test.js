const assert = require("node:assert");
const { test } = require("node:test");

const Parser = require("tree-sitter");

test("can load CSV grammar", () => {
  const parser = new Parser();
  assert.doesNotThrow(() => parser.setLanguage(require("./csv")));
});

test("can load PSV grammar", () => {
  const parser = new Parser();
  assert.doesNotThrow(() => parser.setLanguage(require("./psv")));
});

test("can load TSV grammar", () => {
  const parser = new Parser();
  assert.doesNotThrow(() => parser.setLanguage(require("./tsv")));
});
