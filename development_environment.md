# development environment

## containerized development

use docker dev containers.
Claude has a Dev Container feature.

```text
// .devcontainer/devcontainer.json
"features": {
    "ghcr.io/anthropics/devcontainer-features/claude-code:1.0": {}
},
"mounts": [
    "source=${localEnv:HOME}/.claude,target=/home/vscode/.claude,type=bind"
]
```
