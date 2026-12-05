---
title: Get Started in 2 Easy Steps
description: Quick guide to installing and using Colorist for Python, so you can add color to your terminal output in just 2 easy steps. Includes code examples.
tags:
    - Tutorial
    - Installation
    - PyPI
    - uv
---

# Get Started with Colorist in 2 Easy Steps 🚀
Ready to try the easy way to add color to your Python code? Let's get started:

## 1. Install Colorist for Python Package
Assuming that [Python](https://www.python.org/) is already installed, execute this command in the terminal to install the Colorist package:

=== "pip"

    ```shell title=""
    pip install colorist
    ```

=== "uv"

    Requires a uv project. If you don't have one yet, create it with `uv init` first. Then run your scripts in the project environment with `uv run python script.py`.

    ```shell title=""
    uv add colorist
    ```

=== "brew"

    Homebrew is available for macOS and Linux. It installs the package for its own Python 3.11, so run your scripts with `"$(brew --prefix python@3.11)/bin/python3.11" script.py`.

    ```shell title=""
    brew tap jakob-bagterp/colorist
    brew install colorist
    ```

Find more details in the [installation guide](installation.md).

## 2. First Script
You're now ready to go:

```python linenums="1" hl_lines="3-5"
from colorist import Color, green

green("This is GREEN!")
print(f"Both {Color.RED}RED{Color.OFF}...")
print(f"... and {Color.YELLOW}YELLOW{Color.OFF} are nice colors")
```

How it appears in the terminal:

<pre><code>% <span class="fg-green">This is GREEN!</span>
% Both <span class="fg-red">RED</span>...
% ... and <span class="fg-yellow">YELLOW</span> are nice colors</code></pre>

## Next Steps
Find more usage examples and tutorials in the [user guide](../user-guide/index.md) section.

## Support the Project
If you have already downloaded and tried the package – maybe even used it in a production environment – perhaps you would like to support its development?

!!! tip "Become a Sponsor"
    If you find this project helpful, please consider supporting its development. Your donations will help keep it alive and growing. Every contribution makes a difference, whether you buy a coffee or support with a monthly donation. Find your tier here:

    [Donate on GitHub Sponsors](https://github.com/sponsors/jakob-bagterp){ .md-button .md-button--primary }

    Thank you for your support! 🙌
