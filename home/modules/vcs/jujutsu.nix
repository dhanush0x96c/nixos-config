{ config, lib, ... }:

let
  emailAliases = {
    ${config.my.user.githubEmail} = "dhanush0x96c@github";
    ${config.my.user.gitlabEmail} = "dhanush0x96c@gitlab";
  };

  emailAliasChecks = lib.concatStringsSep ", " (
    (lib.mapAttrsToList (
      email: alias: ''if(stringify(signature.email()) == "${email}", "${alias}")''
    ) emailAliases)
    ++ [ "signature.email().local()" ]
  );
in
{
  programs.jujutsu = {
    enable = true;
    settings = {
      user = {
        name = config.my.user.name;
      };
      "--scope" = [
        {
          "--when".repositories = [ config.my.paths.githubProjects ];
          user.email = config.my.user.githubEmail;
        }
        {
          "--when".repositories = [ config.my.paths.gitlabProjects ];
          user.email = config.my.user.gitlabEmail;
        }
      ];
      ui = {
        default-command = "log";
        pager = "delta";
        diff-formatter = ":git";
      };
      git = {
        private-commits = "description('wip:*') | description('private:*')";
      };
      template-aliases = {
        "format_short_signature(signature)" = ''label("author", coalesce(${emailAliasChecks}))'';
        "format_timestamp(timestamp)" = "timestamp.ago()";
        "commit_timestamp(commit)" = "commit.author().timestamp()";
      };
    };
  };
}
