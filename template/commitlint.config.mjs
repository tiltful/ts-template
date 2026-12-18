const headerPattern = /^(\p{Extended_Pictographic}(?:\uFE0F)?(?:\u200D\p{Extended_Pictographic}(?:\uFE0F)?)*)\s(feat|fix|docs|refactor|perf|test|build|ci|chore|revert)(?:\(([^)]+)\))?: (.+)$/u;

const config = {
  parserPreset: {
    parserOpts: {
      headerPattern,
      headerCorrespondence: ["emoji", "type", "scope", "subject"],
    },
  },
  rules: {
    "header-max-length": [2, "always", 100],
    "type-enum": [2, "always", ["feat", "fix", "docs", "refactor", "perf", "test", "build", "ci", "chore", "revert"]],
    "type-empty": [2, "never"],
    "subject-empty": [2, "never"],
    "subject-full-stop": [2, "never", "."],
  },
};

export default config;
