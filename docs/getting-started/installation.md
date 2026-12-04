---
title: How to Install
description: Learn how to install Colorist for Python using pip, uv, or Homebrew. Quick installation guide and step-by-step instructions.
tags:
    - Installation
    - PyPI
    - uv
    - Homebrew
---

# How to Install Colorist for Python
## Prerequisites
* [Python 3.10 or higher](https://www.python.org)
* Linux, macOS, or Windows operating system

Assuming that Python is installed already, you can install Colorist with any of the following package managers: pip, uv, or Homebrew.

## PyPI
For [PyPI](https://pypi.org/project/colorist-for-python/), execute this command in the terminal:

```shell title=""
pip install colorist
```

Keep the package up to date with this command:

```shell title=""
pip install --upgrade colorist
```

## uv
If you use the [uv](https://docs.astral.sh/uv/) package and project manager, execute this command in the terminal to add Colorist as a dependency to your project. This requires a uv project. If you don't have one yet, create it with `uv init` first:

```shell title=""
uv add colorist
```

Then run your scripts in the project environment:

```shell title=""
uv run python script.py
```

Keep the package up to date with this command:

```shell title=""
uv sync --upgrade-package colorist
```

Alternatively, install Colorist directly into the current virtual environment without updating the project's dependencies:

```shell title=""
uv pip install colorist
```

## Homebrew
If you already have installed the [Homebrew](https://brew.sh) package manager for Mac and Linux, execute this terminal command to tap and install Colorist:

```shell title=""
brew tap jakob-bagterp/colorist
brew install colorist
```

Homebrew installs Colorist for its own Python 3.11, so run your scripts with Homebrew's `python3.11`:

```shell title=""
"$(brew --prefix python@3.11)/bin/python3.11" script.py
```

Use the same commands to keep the package up to date with Homebrew.
