# Henning's Dotfiles

My Linux setup, managed with [mise](https://mise.jdx.dev/).

## Set up a new machine

Prerequisites:
- Git
- Zsh
- [Oh My Zsh](https://ohmyz.sh/)

1. Install [mise](https://mise.jdx.dev/installing-mise.html).
2. Clone the repo and run bootstrap:

   ```sh
   git clone https://github.com/henningway/dotfiles.git
   cd dotfiles
   "$HOME/.local/bin/mise" bootstrap --only dotfiles,tools
   ```

   The absolute path lets bootstrap run before mise is on `PATH`.

3. Open a new Zsh shell. The deployed `.zshrc` activates mise. Put machine-specific shell settings in `~/.zshrc.custom` if needed.

Optional: [`zsh-autosuggestions`](https://github.com/zsh-users/zsh-autosuggestions/blob/master/INSTALL.md#oh-my-zsh). The shell loads it only when it is installed.

## Maintain an existing machine

From the dotfiles checkout, get the latest changes with `git pull`. Then choose what to apply:

- **Dotfiles only:** `mise dot apply`. Edits to files already linked from the checkout take effect after the pull; this deploys new links and changed entries.
- **Tools only:** `mise install` installs tools newly added to [`mise/config.toml`](mise/config.toml). `mise upgrade` updates installed tools to newer versions allowed by that config.
- **Everything:** `mise bootstrap --only dotfiles,tools` reapplies dotfiles and installs tools in one step.

---

This setup was originally based on [Dries Vints's dotfiles](https://github.com/driesvints/dotfiles), but evolved since then.
