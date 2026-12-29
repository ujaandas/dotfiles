{ pkgs }:
pkgs.writeShellApplication {
  name = "mullvad-login";
  runtimeInputs = [ pkgs.mullvad ];
  text = ''
    if [[ $# -ne 1 ]]; then
      echo "usage: mullvad-login SECRET_FILE" >&2
      exit 2
    fi
    secret="$1"

    if [[ ! -r "$secret" ]]; then
      echo "mullvad-login: $secret is not readable" >&2
      exit 1
    fi

    account="$(<"$secret")"
    account="''${account//[[:space:]]/}"
    if [[ -z "$account" ]]; then
      echo "mullvad-login: $secret is empty" >&2
      exit 1
    fi

    # "mullvad account get" exits 0 when logged out or revoked, so inspect its
    # first line. Revoked prints "The current device has been revoked" first,
    # even though the account number appears on a later line.
    current="$(mullvad account get 2>/dev/null || true)"
    first_line="''${current%%$'\n'*}"
    case "$first_line" in
      "Mullvad account:"*)
        current_account="''${first_line#Mullvad account:}"
        current_account="''${current_account//[[:space:]]/}"
        if [[ "$current_account" == "$account" ]]; then
          echo "mullvad-login: already logged in"
          exit 0
        fi
        ;;
    esac

    # No ACCOUNT argument: the CLI reads the account from stdin. Suppress
    # stdout because a successful login prints the account number.
    printf '%s\n' "$account" | mullvad account login >/dev/null
    echo "mullvad-login: logged in"
  '';
}
