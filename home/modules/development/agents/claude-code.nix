_:

{
  programs.claude-code = {
    enable = true;
    context = ./AGENTS.md;
    skills = import ./skills;
  };
}
