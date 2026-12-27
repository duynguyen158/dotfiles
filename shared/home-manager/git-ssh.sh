set -eo pipefail
profile=$1
shift

github=false
for arg in "$@"; do
  case "$arg" in
    git@github.com|github.com|git@ssh.github.com|ssh.github.com) github=true; break ;;
  esac
done
if ! "$github"; then exec ssh "$@"; fi

# Ask OpenSSH which agent it uses. Suppress implicit identity files for this query.
config=$(ssh -G -o IdentityFile=none "$@")
files=()
while read -r option value; do
  case "$option" in
    identityagent)
      case "$value" in
        SSH_AUTH_SOCK|'$SSH_AUTH_SOCK') ;;
        none) echo "GitHub SSH needs an enabled agent." >&2; exit 1 ;;
        *) export SSH_AUTH_SOCK="$value" ;;
      esac ;;
    identityfile|certificatefile)
      if [[ $value != none ]]; then files+=("${value/#\~/$HOME}"); fi ;;
  esac
done <<< "$config"

# Match service, purpose and optional profile as words, never by agent order.
# The default profile takes only unqualified authentication keys.
if ! key=$(ssh-add -L | awk -v profile="$profile" '
  {
    public = $1 " " $2
    $1 = $2 = ""
    label = tolower($0)
    gsub(/[^a-z0-9]+/, " ", label)
    n = split(label, word, " ")
    if (word[1] != "github" || word[2] != "authentication") next
    if (profile == "default" ? n == 2 : n == 3 && word[3] == profile) {
      selected = public
      matches++
    }
  }
  END { if (matches != 1) exit 1; print selected }
'); then
  echo "Expected one GitHub authentication key for profile '$profile'. Check the SSH agent and key comments." >&2
  exit 1
fi

# OpenSSH adds configured identities to -i. Don't let another account sign in.
for file in "${files[@]}"; do
  if [[ $file != *.pub ]] || ! read -r algorithm data _ < "$file" || [[ "$algorithm $data" != "$key" ]]; then
    echo "Conflicting SSH identity for GitHub. Check your SSH configuration." >&2
    exit 1
  fi
done

identity=$(mktemp)
trap 'rm -f "$identity"' EXIT
printf '%s\n' "$key" > "$identity"
ssh -S none -o IdentitiesOnly=yes -i "$identity" "$@"
