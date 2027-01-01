import vitest from "@vitest/eslint-plugin";
import tseslint from "typescript-eslint";

const noCommentsExceptExportDocs = {
  meta: {
    type: "problem",
    schema: [],
    messages: {
      banned:
        "Comments are banned here. Delete it and say it with a name, a type or a small function. Only a /** doc */ directly above an export is allowed.",
    },
  },
  create(context) {
    const { sourceCode } = context;
    return {
      Program() {
        for (const comment of sourceCode.getAllComments()) {
          const isDocBlock = comment.type === "Block" && comment.value.startsWith("*");
          const documentsExport = sourceCode.getTokenAfter(comment)?.value === "export";
          if (!(isDocBlock && documentsExport)) {
            context.report({ loc: comment.loc, messageId: "banned" });
          }
        }
      },
    };
  },
};

export default [
  { ignores: ["node_modules/**", "coverage/**", "dist/**", "build/**", ".next/**", "*.config.*"] },
  ...tseslint.configs.strict,
  {
    files: ["{src,tests}/**/*.{ts,tsx}"],
    linterOptions: { noInlineConfig: true },
    plugins: { local: { rules: { "no-comments-except-export-docs": noCommentsExceptExportDocs } } },
    rules: {
      "local/no-comments-except-export-docs": "error",
      "@typescript-eslint/ban-ts-comment": [
        "error",
        { "ts-expect-error": true, "ts-ignore": true, "ts-nocheck": true },
      ],
    },
  },
  {
    files: ["**/*.test.{ts,tsx}"],
    plugins: { vitest },
    rules: { "vitest/no-focused-tests": "error", "vitest/no-disabled-tests": "error" },
  },
];
