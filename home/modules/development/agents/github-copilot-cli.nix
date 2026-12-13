_:

{
  programs.github-copilot-cli = {
    enable = true;
    context = ./AGENTS.md;
    skills = import ./skills;
  };
}
