+++
command = "feature"
description = "Capture repository architecture via workspace_snapshot, identify any missing context files, sample exemplar modules, and implement a new feature end-to-end."
name = "feature-builder"
tools = [
    "workspace_snapshot",
    "read_file",
    "repo_map",
    "search",
    "create_file",
    "edit_file",
]
+++
# Snapshot-Driven Feature Implementation Workflow

Follow this structured workflow to rapidly understand the repository and implement a new feature cleanly:

## 1. Capture the Repository (`workspace_snapshot`)
- Call `workspace_snapshot` first to capture the full directory tree and core source files (`Cargo.toml`, `src/main.rs`, `src/core/**`, `src/tools.rs`, `src/ui/**`, and configured external files).
- Use this snapshot to map the crate's architecture, data flow, event loop (`EngineCommand` / `EngineEvent`), configuration layer (`Config`), and central registries (such as `register_tools!` in `src/tools.rs`).

## 2. Evaluate Context Sufficiency & Identify Missing Files
- Before writing code, explicitly check whether the files included in the snapshot are sufficient to implement the feature or if specific `content excluded` files in the directory tree must be read:
  - **Check sibling implementations:** If adding a new variant of an existing abstraction (e.g., a new tool in `src/tools/` or a new UI modal), select 2–4 representative sibling files from the tree that were excluded from the snapshot content.
  - **Check shared utilities:** Identify any shared helper modules (e.g., `src/tools/utils/mod.rs`, `edit.rs`, `fs.rs`, `path.rs`) referenced by the registry or sibling modules so you reuse existing helpers instead of duplicating logic.
  - **Check recent history (if relevant):** Use `git` (`action: "log"` / `"show"`) or `search` to verify conventions from recent refactors.

## 3. Read Targeted Exemplars (`read_file` / `repo_map`)
- Read the identified exemplar and utility files in parallel using `read_file` (or `repo_map` with `action: "definition"` / `"references"`).
- Note exact conventions: trait implementations (`BlockingTool` vs `AsyncTool`), argument structs (`Deserialize` + `JsonSchema` doc comments), security/path validation helpers, and approval preview hooks (`format_approval`).

## 4. Implement & Wire End-to-End (`create_file` & `edit_file`)
- Create new module files with `create_file` and wire them into the existing architecture with `edit_file`:
  - Module declaration and registration macro/dispatch table.
  - Approval preview formatting and `call_signature` rules.
  - Default configuration settings (`src/core/config.rs`) and live state updates (`src/core.rs` / `src/ui.rs`) if the feature affects runtime state.

## 5. Verify (`cargo`)
- Run `cargo` with `action: "clippy"`, `action: "fmt_check"`, and `action: "check"` (and `action: "fmt"` if formatting diffs are reported) to ensure zero warnings and clean formatting.
