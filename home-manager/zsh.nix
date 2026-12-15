{pkgs,...}:
{
  # Shell sugar
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  # Local shell configuration
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    sessionVariables = {
      EDITOR = "hx";
    };
  shellAliases = {
    sail = "[ -f sail ] && sh sail || sh vendor/bin/sail";
  };

    history.size = 10000;

    initContent = ''
      # enable orbstack commands
      if [ -f ~/.orbstack/shell/init.zsh ]; then
        source ~/.orbstack/shell/init.zsh
      fi
      # enable mise-en-plase
      if [ -f ~/.local/bin/mise ]; then
        eval "$(~/.local/bin/mise activate zsh)"
      fi
    '';

  };

}
