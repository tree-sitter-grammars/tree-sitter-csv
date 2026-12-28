{
  "targets": [
    {
      "target_name": "tree_sitter_csv_binding",
      "dependencies": [
        "<!(node -p \"require('node-addon-api').targets\"):node_addon_api_except",
      ],
      "include_dirs": [
        "csv/src",
      ],
      "sources": [
        "csv/src/parser.c",
        "psv/src/parser.c",
        "tsv/src/parser.c",
        "bindings/node/binding.cc",
      ],
      "conditions": [
        ["OS!='win'", {
          "cflags_c": [
            "-std=c11",
          ],
        }, { # OS == "win"
          "cflags_c": [
            "/std:c11",
            "/utf-8",
          ],
        }],
      ],
    }
  ]
}
