{
  lib,
  pkgs,
  ...
}:
{
  programs.zsh = {
    enable = true;

    autocd = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history = {
      size = 10000;
      save = 10000;
      share = true;
      ignoreDups = true;
      ignoreSpace = true;
      extended = true;
    };

    shellAliases = {
      ls = "eza --icons=always $@";
      ll = "eza -l";
      la = "eza -la";
      lso = "ls";

      bat = "bat --paging=never";

      top = "btop";
      topo = "top";

      cd = "z";
      cdo = "cd";
    };

    initContent = lib.mkBefore ''
      export EDITOR=vim
      export FZF_DEFAULT_COMMAND="fd --type f"
      eval "$(zoxide init zsh)"
      eval "$(direnv hook zsh)"
      source ${./p10k.zsh}
    '';

    plugins = [
      {
        name = pkgs.zsh-powerlevel10k.pname;
        inherit (pkgs.zsh-powerlevel10k) src;
        file = "powerlevel10k.zsh-theme";
      }
    ];
  };
}
