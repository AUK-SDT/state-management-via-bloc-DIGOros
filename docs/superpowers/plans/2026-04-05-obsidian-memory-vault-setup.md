# Obsidian "Second Brain" Memory Vault Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Establish a persistent "memory vault" in Obsidian and connect the current project to it.

**Architecture:** A central vault at `/home/m/Documents/Core/GEMINI/` for cross-project knowledge and a `GEMINI.md` "key" in the project root to link the workspace.

**Tech Stack:** Markdown, Shell.

---

### Task 1: Initialize Global Vault Structure

**Files:**
- Create: `/home/m/Documents/Core/GEMINI/Index.md`
- Create: `/home/m/Documents/Core/GEMINI/Global_Memory.md`
- Create: `/home/m/Documents/Core/GEMINI/Projects/.gitkeep`
- Create: `/home/m/Documents/Core/GEMINI/Knowledge/.gitkeep`

- [ ] **Step 1: Create Index.md with initial structure**
- [ ] **Step 2: Create Global_Memory.md**
- [ ] **Step 3: Create directory structure and .gitkeep files**

### Task 2: Create Project-Specific Memory Folder

**Files:**
- Create: `/home/m/Documents/Core/GEMINI/Projects/project8_mukhailo_kustov/Context.md`
- Create: `/home/m/Documents/Core/GEMINI/Projects/project8_mukhailo_kustov/Memories.md`

- [ ] **Step 1: Create Context.md with project description**
- [ ] **Step 2: Create empty Memories.md**

### Task 3: Create Project "Key" File

**Files:**
- Create: `GEMINI.md` (project root)

- [ ] **Step 1: Create GEMINI.md with vault path and instructions**
- [ ] **Step 2: Verify access to the vault from the key file**

### Task 4: Finalize and Save Global Memory

- [ ] **Step 1: Use `save_memory` to record the vault path and the use of `GEMINI.md` as the primary context loader.**
