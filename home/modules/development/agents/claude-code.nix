_:

{
  programs.claude-code = {
    enable = true;
    memory.source = ./AGENTS.md;
    skills = import ./skills;
  };
}
