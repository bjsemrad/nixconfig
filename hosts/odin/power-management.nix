{ pkgs, ... }:
{
  services.upower.enable = true;

  # Suspend is decided here rather than by epochshell, which only reports idleness through
  # logind's IdleHint (idleHintAfter in users/brian/modules/epochshell). Sleeps once no check has
  # seen activity for idle_time, so about idleHintAfter + idle_time after the last input.
  services.autosuspend = {
    enable = true;
    settings = {
      interval = 60;
      idle_time = 1800;
    };
    checks = {
      # A user session with IdleHint=no is activity: the desktop until epochshell marks it idle
      # (Stay Awake and video playback keep it at no), and SSH or TTY logins.
      LogindSessionsIdle = { };
    };
  };
}

