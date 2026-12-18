import js from "@eslint/js";
import vue from "eslint-plugin-vue";
import tseslint from "typescript-eslint";

export default tseslint.config(
  js.configs.recommended,
  ...tseslint.configs.recommended,
  ...vue.configs["flat/recommended"],
  {
    files: ["**/*.vue"],
    languageOptions: {
      parserOptions: { parser: tseslint.parser },
    },
  },
  {
    files: ["app/pages/**/*.vue", "app/architecture/**/*.vue"],
    rules: { "vue/multi-word-component-names": "off" },
  },
  {
    ignores: [".nuxt/**", ".output/**", "node_modules/**"],
  },
);
