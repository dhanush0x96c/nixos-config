pkgs: {
  cat = "${pkgs.bat}/bin/bat";
  la = "eza -lAh";
  tree = "eza --tree --git-ignore";

  # Git aliases
  g = "git";
  ga = "git add";
  gb = "git branch";
  gba = "git branch --all";
  gc = "git commit --verbose";
  "gc!" = "git commit --verbose --amend";
  gca = "git commit --verbose --all";
  gd = "git diff";
  gds = "git diff --staged";
  glog = "git log --oneline --decorate --graph";
  gp = "git push";
  gpl = "git pull";
  gs = "git status --short";
  gsw = "git switch";
  gswc = "git switch -c";
}
