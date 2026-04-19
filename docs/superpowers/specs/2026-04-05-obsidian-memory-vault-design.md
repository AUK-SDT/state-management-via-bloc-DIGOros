# Design Spec: Obsidian "Second Brain" Memory Vault
**Date:** 2024-05-20 (Conceptual)
**Status:** Draft

## 1. Overview
This project establishes a persistent "memory vault" using an Obsidian folder at `/home/m/Documents/Core/GEMINI/`. This vault acts as a cross-project knowledge base and project-specific memory for Gemini CLI, allowing it to maintain context, learn patterns, and track decisions across different workspaces.

## 2. Vault Structure (`/home/m/Documents/Core/GEMINI/`)

### 2.1. Core Files
- **`Index.md`**: The central entry point. Contains links to active projects, global preferences (coding style, library choices), and a high-level cross-project task summary.
- **`Global_Memory.md`**: Persists core facts, user-specific preferences, and long-term instructions that apply across all sessions.

### 2.2. Folders
- **`Projects/`**: Contains subfolders named after the project (e.g., `project8_mukhailo_kustov/`).
    - **`Context.md`**: Detailed project description, technology stack, architecture overview, and core goals.
    - **`Memories.md`**: Records key technical decisions, architectural shifts, complex bug resolutions, and lessons learned.
- **`Knowledge/`**: A library of reusable code snippets, architectural patterns, and observed library quirks or best practices.

## 3. The Project "Key" (`GEMINI.md`)
Each project workspace will contain a `GEMINI.md` file in its root. This file serves as the "connection" to the vault.

### 3.1. Standard Content
- **Vault Location**: Absolute path to `/home/m/Documents/Core/GEMINI/`.
- **Initialization Directive**: Instructions for Gemini CLI to read `Index.md` and the project-specific `Context.md` upon entry.
- **Project Identifier**: A unique name or ID used to map the workspace to its folder in `Projects/`.
- **Operational Guidelines**: Rules for how Gemini CLI should update the vault (e.g., "Log every major architectural decision in `Memories.md`").

## 4. Operational Workflow
1. **Entry**: Gemini CLI detects `GEMINI.md` in the workspace root.
2. **Sync**: Reads `GEMINI.md`, follows the path to the vault, and reads `Index.md` and project-specific `Context.md`.
3. **Execution**: During development, Gemini CLI refers to `Knowledge/` for patterns and `Memories.md` for past decisions.
4. **Maintenance**: Upon completing a task or making a major decision, Gemini CLI updates the relevant file in the vault (e.g., adding a new entry to `Memories.md`).

## 5. Success Criteria
- Gemini CLI can successfully locate and read the vault from any project containing a `GEMINI.md` key.
- Information persists across different projects and sessions.
- The vault remains human-readable (Obsidian-friendly) and machine-parsable.
