{ pkgs, ... }:
let
  passphraseSecret = "ssh-key-passphrase";

  # SSH_ASKPASS helper: hands the key passphrase to ssh-add. The passphrase is a
  # root-only sops secret, so `sudo` is what gates it — and sudo on thor accepts
  # the fingerprint (fprintd enables pam_fprintd for sudo by default).
  sshFingerprintAskpass = pkgs.writeShellScript "ssh-fingerprint-askpass" ''
    exec /run/wrappers/bin/sudo ${pkgs.coreutils}/bin/cat /run/secrets/${passphraseSecret}
  '';

  # Load ~/.ssh/id_ed25519 into the running agent after a fingerprint scan.
  sshUnlock = pkgs.writeShellScriptBin "ssh-unlock" ''
    ${pkgs.openssh}/bin/ssh-add -l >/dev/null 2>&1 && exit 0
    echo "Touch the fingerprint reader to unlock your SSH key" >&2
    SSH_ASKPASS=${sshFingerprintAskpass} SSH_ASKPASS_REQUIRE=force \
      ${pkgs.openssh}/bin/ssh-add "$HOME/.ssh/id_ed25519"
  '';
in
{
  services.fprintd.enable = true;

  # Passphrase for ~/.ssh/id_ed25519, readable only by root.
  sops.secrets.${passphraseSecret} = {
    owner = "root";
    mode = "0400";
  };

  environment.systemPackages = [ sshUnlock ];

  # gcr-ssh-agent only puts SSH_AUTH_SOCK in the systemd user environment, which
  # shells started from the compositor don't inherit — point them at it too.
  environment.extraInit = ''
    if [ -z "$SSH_AUTH_SOCK" ] && [ -n "$XDG_RUNTIME_DIR" ]; then
      export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"
    fi
  '';

  # Before every ssh connection (including git over ssh): if the agent holds no
  # key yet, unlock it with the fingerprint. If that fails or is cancelled, the
  # Match simply doesn't apply and ssh falls back to the usual passphrase prompt.
  programs.ssh.extraConfig = ''
    Match exec "${sshUnlock}/bin/ssh-unlock"
  '';

  # security.pam.services.swaylock = {
  #   text = ''
  #     auth sufficient pam_unix.so try_first_pass likeauth nullok
  #     auth sufficient pam_fprintd.so
  #     auth include login
  #   '';
  # };

  # security.pam.services.hyprlock = {
  #   text = ''
  #     auth sufficient pam_unix.so try_first_pass likeauth nullok
  #     auth sufficient pam_fprintd.so
  #     auth include login
  #   '';
  # };

}
