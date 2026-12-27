{ pkgs, ... }:

{
  programs.git = {
    enable = true;
    signing.format = "ssh";

    settings = {
      gpg = {
        format = "ssh";
        ssh = {
          program = "/Applications/1Password.app/Contents/MacOS/op-ssh-sign";
        };
      };
      commit = {
        gpgsign = true;
      };
      user = {
        # Remember to replace public signing key if needed
        signingkey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGVR3QQs3FFCSwP1EXFcS4No2pnDNhGmrB9siXeycKkP";
        name = "Duy Nguyen";
        email = "57234880+duynguyen158@users.noreply.github.com";
      };
      ssh.variant = "ssh";
      core = {
        editor = "nvim";
        sshCommand = "${pkgs.writeShellScript "git-ssh" (builtins.readFile ../../../shared/home-manager/git-ssh.sh)} default";
      };
      init = {
        defaultBranch = "main";
      };
      url."git@github.com:" = {
        insteadOf = "https://github.com/";
      };
    };

    lfs.enable = true;
  };
}
