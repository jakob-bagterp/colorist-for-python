# Documentation Site 📚
The documentation template and build pipeline is based on [Zensical](https://zensical.org/) – a rewritten extension of [MkDocs](https://www.mkdocs.org/) and [Material for MkDocs](https://squidfunk.github.io/mkdocs-material/) – and this directory contains the source files for building the documentation.

## Configuration
Find the configuration in the `mkdocs.yml` file in the root of the project.

## Dependencies
Overview of the dependencies:

* Build tool: [Zensical](https://zensical.org/)
* Plugin: [mkdocstrings](https://mkdocstrings.github.io) for source code documentation

You can find all the dependencies in the `pyproject.toml` file. How to install them from the root of the project:

```bash
uv sync --frozen --group docs
```

## Build Pipeline
All build steps and documentation testing are automated using [GitHub Actions](https://github.com/features/actions).

You can find the workflow files in the `/.github/workflows` directory. For example:

* `test_docs.yml`
* `docs.yml`
* etc.

## Useful Commands
### Build
Basic build command:

```bash
uv run zensical build
```

For a clean build and stricter checks, use the following command:

```bash
uv run zensical build --clean --strict
```

### Local Development and Previewing
To preview the documentation hosted on a local machine, use the following command:

```bash
uv run zensical serve
```
