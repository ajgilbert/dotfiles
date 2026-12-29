eval "$(/opt/homebrew/bin/brew shellenv)"

export BASH_SILENCE_DEPRECATION_WARNING=1

[[ -r "/opt/homebrew/etc/profile.d/bash_completion.sh" ]] && . "/opt/homebrew/etc/profile.d/bash_completion.sh"

alias lxp9-cm='ssh -fNM lxp9'
alias lxp9-cm-check='ssh -O check lxplus.cern.ch'
alias lxp9-cm-exit='ssh -O exit lxplus.cern.ch'

# bash-completion's handlers for these don't expand globs, so `rm *.root<TAB>`
# stops listing matches. Replace them with plain readline completion (bashdefault
# does the glob expansion). `complete -r` isn't enough: bash-completion's default
# loader (complete -D) just re-registers a handler on first TAB.
complete -o bashdefault -o default rm mv cp ls cat

# List subdirectories of current dir, ordered by
# when a file inside was last modified
lsdbyfile() {
  for d in */; do
    latest=$(find "$d" -type f -exec stat -f "%m" {} + 2>/dev/null | sort -rn | head -n 1)
    [ -n "$latest" ] && echo "$latest $d"
  done | sort -rn | while read -r ts d; do
    echo "$(date -r "$ts" "+%Y-%m-%d %H:%M:%S")  $d"
  done
}

# Added by git-ai installer on Thu Dec 17 15:18:38 2026
export PATH="/Users/Andrew/.git-ai/bin:$PATH"
