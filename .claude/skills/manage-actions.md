---
invoke: manage-actions
description: Add or remove an action from the project launcher
triggers:
  - add action
  - remove action
  - add launcher action
  - remove launcher action
  - new action
  - delete action
---

# Manage directory-launcher actions

When the user asks to add or remove an action from the launcher, update **both** files below to keep them in sync.

## Files to update

### 1. `zsh_functions/project-launcher.zsh`

Three changes per action:

1. **`printf` list** — Add or remove the action name from the `printf "cd\nclaude\n..."` line (keep alphabetical order after `cd`).
2. **`case` branch** — Add or remove the corresponding branch inside the `case "$action"` block. Follow the existing alignment style:
   ```
   action) command ;;
   ```
   For editors/tools that open in the current directory, use `action) command . ;;`. For CLI tools, use `action) command ;;`.
3. **`--height=N`** — Set N to (number of actions) + 3.

### 2. `README.md`

Add or remove the row in the **Actions** table (the table under `## Actions`). Follow the existing format:

```
| `name` | Description of what the action does |
```

## Rules

- `cd` is the default fallback action and must never be removed.
- Keep the `printf` list and table rows in the same order: `cd` first, then remaining actions alphabetically.
- When adding an action, ask the user for the command to run and a short description if not provided.
