#import "../_template.typ": page

#show: page.with(title: "Installing distros on WSL")

= Target

- MSYS2 on Windows 11

= Prerequisites

Before starting, ensure you have:

- WSL2

= How to

== Installing an online distro

First, view the list of available distributions and note the name of your preferred distro from the `NAME` column:

```bash
wsl --list --online
```

To install the distribution, run:


```bash
wsl --install -d "<distro_name>"
```
Required Arguments:

- `-d "<distro_name>"`: Replace `"<distro_name>"` with the exact name found in the `NAME` column.

Optional Arguments:

- `--location "<destination>"`: Specifies the directory (using MSYS2-style paths) where the distro should be stored. \
  Example: `/c/Users/yourname/my-wsl-distros`

- `--name "<custom_alias>"`: Assigns a custom alias to your installed distro. \
  Example: Replace `"<custom_alias>"` with any name you prefer, like `my-ubuntu`.
