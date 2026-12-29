let
  keys = import ./keys.nix;
in
{
  "mullvad-account.age".publicKeys = [
    keys.macbookPubKey
  ];
}
