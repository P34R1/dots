# Only execute this file once per shell.
set -q __fish_config_sourced; and exit
set -g __fish_config_sourced 1

status is-interactive; and begin
  # Binds
  bind -ea # reset binds
  bind ctrl-w "just watch"

  # Abbreviations
  abbr -a -- nv nvim
  abbr -a -- ns nh os switch

  abbr -a --set-cursor='|' -- jjd 'jj desc -m "|"'
  abbr -a --set-cursor='|' -- jjc 'jj ci -m "|"'
  abbr -a --set-cursor='|' -- jjn 'jj new -m "|"'

  abbr -a -- l ls -al
  abbr -a -- tre ls --git-ignore -aT

  alias ls eza
  alias r trash

  # Interactive shell initialisation
  direnv hook fish | source
  zoxide init fish | source

  set -g fish_color_command blue
  set -g fish_color_quote yellow

  set -gx GPG_TTY (tty)
  set -gx EDITOR nvim
  set -gx VISUAL nvim
  fish_add_path ~/.cargo/bin ~/.nix-profile/bin
end
