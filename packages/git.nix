{
  perSystem = {pkgs, ...}: let
    # GIT_CONFIG_SYSTEM replaces /etc/gitconfig rather than adding to it, so pull
    # it back in (e.g. NixOS programs.git.config). A missing include is skipped.
    # It comes first so the identity below wins over any [user] in it.
    gitConfig = pkgs.writeText "gitconfig" ''
      [include]
        path = /etc/gitconfig
      [user]
        name = David Poole
        email = dtpoole@users.noreply.github.com
    '';
  in {
    # Identity goes in system-scope config, not GIT_AUTHOR_*/GIT_COMMITTER_* env vars:
    # env vars outrank even repo-local .git/config, so they silently hijack commits in
    # any repo with its own user.email. System scope is the lowest precedence, so
    # ~/.gitconfig and per-repo config both override it.
    #
    # Wrap only bin/git. git-upload-pack and git-receive-pack are symlinks to git and
    # rely on argv[0] dispatch, which an exec'ing shell wrapper destroys.
    packages.git = pkgs.symlinkJoin {
      name = "git";
      paths = [pkgs.git];
      nativeBuildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram $out/bin/git \
          --set-default GIT_CONFIG_SYSTEM ${gitConfig}
      '';
    };
  };
}
