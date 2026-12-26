_: {
  programs.opencode = {
    enable = true;

    cli = {
      theme.name = "catppuccin";
      diffs.wrap = "word";
      session = {
        sidebar = "hide";
        scrollbar = false;
        thinking = "hide";
      };
      animations = true;
    };

    settings = {
      update = "disable";
      formatter = true;

      permissions = [
        # Ask for shell by default
        {
          action = "shell";
          resource = "*";
          effect = "ask";
        }

        # Routine read-only inspection
        {
          action = "shell";
          resource = "git status *";
          effect = "allow";
        }
        {
          action = "shell";
          resource = "git diff *";
          effect = "allow";
        }
        {
          action = "shell";
          resource = "git log *";
          effect = "allow";
        }
        {
          action = "shell";
          resource = "git show *";
          effect = "allow";
        }

        # Never run these
        {
          action = "shell";
          resource = "git push *";
          effect = "deny";
        }
        {
          action = "shell";
          resource = "sudo *";
          effect = "deny";
        }
        {
          action = "shell";
          resource = "git reset --hard *";
          effect = "deny";
        }
        {
          action = "shell";
          resource = "git clean -f*";
          effect = "deny";
        }

        # Protect key material
        {
          action = "read";
          resource = "~/.ssh/*";
          effect = "deny";
        }
        {
          action = "read";
          resource = "~/.gnupg/*";
          effect = "deny";
        }
        {
          action = "read";
          resource = "~/.aws/*";
          effect = "deny";
        }
        {
          action = "edit";
          resource = "~/.ssh/*";
          effect = "deny";
        }
        {
          action = "edit";
          resource = "~/.gnupg/*";
          effect = "deny";
        }
        {
          action = "edit";
          resource = "~/.aws/*";
          effect = "deny";
        }
      ];
    };

    validateFiles = {
      config = true;
      cli = true;
    };
  };
}
