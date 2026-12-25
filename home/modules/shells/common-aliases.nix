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
  gs = "git show";
  gst = "git status --short";
  gsw = "git switch";
  gswc = "git switch -c";

  # Jujutsu aliases
  j = "jj";
  ja = "jj abandon";
  jb = "jj bookmark";
  jbsp = "jj bookmark set -r @-";
  jc = "jj commit";
  jd = "jj diff";
  jdesc = "jj desc";
  je = "jj edit";
  jen = "jj edit @+";
  jep = "jj edit @-";
  jf = "jj git fetch";
  jl = "jj log -r 'all()'";
  jn = "jj new";
  jp = "jj git push";
  jr = "jj redo";
  js = "jj show";
  jsn = "jj show @+";
  jsp = "jj show @-";
  jsq = "jj squash";
  jst = "jj status";
  ju = "jj undo";
}
