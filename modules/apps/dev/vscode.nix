{ den, ... }:
{
  den.aspects.apps.dev.vscode = {
    includes = [
      (den.batteries.unfree [
        "vscode"
        "vscode-extension-ms-vscode-remote-remote-containers"
      ])
    ];

    persistHome.directories = [
      ".config/Code"
      ".vscode"
    ];

    provides.to-users.homeManager =
      { pkgs, ... }:
      {
        programs.vscode = {
          enable = true;
          package = pkgs.vscode;
          mutableExtensionsDir = false;

          profiles.default = {
            enableExtensionUpdateCheck = false;
            enableUpdateCheck = false;

            userSettings = {
              "chat.disableAIFeatures" = true;
              "workbench.iconTheme" = "material-icon-theme";
              "window.titleBarStyle" = "custom";
              "git.autofetch" = true;
              "git.confirmSync" = false;
            };

            extensions = with pkgs.vscode-extensions; [
              pkief.material-icon-theme
              saoudrizwan.claude-dev
              ms-vscode-remote.remote-containers
              eamodio.gitlens
            ];
          };
        };
      };
  };
}