# EAASI Kube

This repository contains a reference configuration for bootstrapping EAASI-specific [Kubernetes](https://kubernetes.io/) clusters.

## Development

This project uses [Mise](https://github.com/jdx/mise) for managing development tools, environment variables and tasks.
Detailed installation instructions can be found in its official [documentation](https://mise.jdx.dev/installing-mise.html).

Once installed, Mise should be activated in the current shell session by following [instructions](https://mise.jdx.dev/installing-mise.html#shells) for your specific shell.

> [!TIP]
> Optionally, autocompletion for your shell can be set up as documented [here](https://mise.jdx.dev/installing-mise.html#autocompletion). Besides the Mise CLI itself, this will also enable autocompletion for all project-specific tasks.

For an overview of all available tasks and their parameters, take a look at the provided [config](./mise) or simply run:

```console
mise tasks ls
```

> [!NOTE]
> Running any task will automatically install all required development tools as needed (see [docs](https://mise.jdx.dev/dev-tools/#auto-install-mechanisms)).
> For direct use outside of tasks, these tools can also be installed explicitly by executing:
>
> ```console
> mise install
> ```

## License

This repository and its content are distributed under the [Apache-2.0](./LICENSE) license.

Copyright (c) 2025 Yale University (unless otherwise noted).
