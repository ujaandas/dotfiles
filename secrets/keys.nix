{
  macbookPubKey = builtins.replaceStrings [ "\n" "\r" ] [ "" "" ] (builtins.readFile ./macbook.pub);
}
