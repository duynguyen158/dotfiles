# GitHub accepts the first matching agent key, even for the wrong account.
for arg in "$@"; do
  case "$arg" in
    github.com|git@github.com|ssh.github.com|git@ssh.github.com)
      exec ssh -o IdentitiesOnly=yes "$@" ;;
  esac
done
exec ssh "$@"
