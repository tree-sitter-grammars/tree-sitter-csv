#include <napi.h>

typedef struct TSLanguage TSLanguage;

extern "C" TSLanguage *tree_sitter_csv();
extern "C" TSLanguage *tree_sitter_psv();
extern "C" TSLanguage *tree_sitter_tsv();

// "tree-sitter", "language" hashed with BLAKE2
const napi_type_tag LANGUAGE_TYPE_TAG = {
  0x8AF2E5212AD58ABF, 0xD5006CAD83ABBA16
};

Napi::Object Init(Napi::Env env, Napi::Object exports) {
    auto csv = Napi::Object::New(env);
    csv["name"] = Napi::String::New(env, "csv");
    auto csv_language = Napi::External<TSLanguage>::New(env, tree_sitter_csv());
    csv_language.TypeTag(&LANGUAGE_TYPE_TAG);
    csv["language"] = csv_language;

    auto psv = Napi::Object::New(env);
    psv["name"] = Napi::String::New(env, "psv");
    auto psv_language = Napi::External<TSLanguage>::New(env, tree_sitter_psv());
    psv_language.TypeTag(&LANGUAGE_TYPE_TAG);
    psv["language"] = psv_language;

    auto tsv = Napi::Object::New(env);
    tsv["name"] = Napi::String::New(env, "tsv");
    auto tsv_language = Napi::External<TSLanguage>::New(env, tree_sitter_tsv());
    tsv_language.TypeTag(&LANGUAGE_TYPE_TAG);
    tsv["language"] = tsv_language;

    exports["csv"] = csv;
    exports["psv"] = psv;
    exports["tsv"] = tsv;
    return exports;
}

NODE_API_MODULE(tree_sitter_csv_binding, Init)
