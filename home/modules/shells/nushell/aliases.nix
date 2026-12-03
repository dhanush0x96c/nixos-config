{ pkgs, ... }:

{
  programs.nushell = {
    shellAliases = {
      cat = "${pkgs.bat}/bin/bat";
      la = "eza -lAh";
      md = "mkdir";
      tree = "eza --tree --git-ignore";

      # Git aliases
      g = "git";
      ga = "git add";
      gaa = "git add --all";
      gb = "git branch";
      gc = "git commit --verbose";
      gcb = "git checkout -b";
      gcmsg = "git commit --message";
      gco = "git checkout";
      gd = "git diff";
      gds = "git diff --staged";
      gf = "git fetch";
      gl = "git log";
      glo = "git log --oneline --decorate";
      glog = "git log --oneline --decorate --graph";
      gm = "git merge";
      gp = "git push";
      gpf = "git push --force-with-lease";
      gpl = "git pull";
      grb = "git rebase";
      grs = "git restore";
      grst = "git restore --staged";
      gst = "git status";
      gsw = "git switch";
      gswc = "git switch --create";
    };
  };
}
