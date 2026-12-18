import { readFileSync } from "node:fs";
import { stdout } from "node:process";
import { URL } from "node:url";
import { spawnSync } from "node:child_process";

function git(...args) {
  const result = spawnSync("git", args, { encoding: "utf8" });
  if (result.status !== 0) {
    throw new Error(result.stderr.trim() || `git ${args.join(" ")} failed`);
  }
  return result.stdout.trim();
}

const pkg = JSON.parse(readFileSync(new URL("../package.json", import.meta.url), "utf8"));
const baselineTag = "v0.1.0";

if (pkg.version !== "0.1.0") {
  throw new Error(`The initial release tag expects package version 0.1.0; found ${pkg.version}.`);
}
if (git("status", "--porcelain")) {
  throw new Error("Working tree must be clean before initializing release tags.");
}
if (git("branch", "--show-current") !== "main") {
  throw new Error("Run release initialization from the main branch.");
}
if (git("tag", "--list", "v*")) {
  throw new Error("Version tags already exist; release initialization is only for a new repository.");
}
git("remote", "get-url", "origin");
const localHead = git("rev-parse", "HEAD");
const remoteMain = git("ls-remote", "origin", "refs/heads/main").split(/\\s+/)[0];
if (remoteMain !== localHead) {
  throw new Error("Push the current main commit to origin before initializing release tags.");
}
git("tag", "--annotate", baselineTag, "--message", "Initial version v0.1.0 (baseline tag; not a published release)");
git("push", "origin", baselineTag);
stdout.write(`Pushed baseline tag ${baselineTag}. The first actual release can now be prepared with task release.\n`);
