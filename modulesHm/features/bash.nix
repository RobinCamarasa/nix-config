{
  pkgs,
  lib,
  config,
  ...
}:
{
  options = {
    ft.bash.enable = lib.mkEnableOption "enables bash";
    ft.bash.TSPATH = lib.mkOption {
      default = "/etc/nixos";
      type = pkgs.lib.types.str;
      description = "set TSPATH variable";
    };
    ft.bash.NGPATH = lib.mkOption {
      default = "";
      type = pkgs.lib.types.str;
      description = "set NGPATH variable";
    };
  };
  config = {
    home.packages = lib.mkIf config.ft.bash.enable [ pkgs.neofetch ];
    programs.bash = lib.mkIf config.ft.bash.enable {
      enable = true;
      enableCompletion = true;
      bashrcExtra = ''
          if [[ $- == *i* ]] && [[ -z "$BASHRC_EXTRA_RAN" ]]; then
            export BASHRC_EXTRA_RAN=1

            clear
            printf "\033[1m🌞 Greetings on this beautiful %s!\033[0m\n\n" "$(LC_TIME=C date +%A)"

            joke=$(mktemp)
            fact=$(mktemp)
            quote=$(mktemp)
            robin=$(mktemp)
            wietske=$(mktemp)
            marie=$(mktemp)
            quotecontent=$(mktemp)
            quoteauthor=$(mktemp)

            {
              curl -s "https://api.api-ninjas.com/v1/dadjokes" \
                -H "X-Api-Key: $(pass api/dadjokes)" \
                | jq -r '.[0].joke' > $joke
            } > /dev/null 2>&1 &

            {
              curl -s "https://api.api-ninjas.com/v1/factoftheday" \
                -H "X-Api-Key: $(pass api/fact)" \
                | jq -r '.[0].fact' > $fact
            } > /dev/null 2>&1 &

            {
              curl -s "https://api.api-ninjas.com/v2/quoteoftheday" \
                -H "X-Api-Key: $(pass api/quote)" > $quote
              jq '.[0].quote' "$quote" > $quotecontent
              jq '.[0].author' "$quote" > $quoteauthor
            } > /dev/null 2>&1 &  

            {
              curl -s "https://api.api-ninjas.com/v1/horoscope?zodiac=leo" \
                -H "X-Api-Key: $(pass api/zodiac)" \
                | jq -r '.horoscope' > $marie
            }  > /dev/null 2>&1 &

            {
              curl -s "https://api.api-ninjas.com/v1/horoscope?zodiac=aries" \
                -H "X-Api-Key: $(pass api/zodiac)" \
                | jq -r '.horoscope' > $wietske
            }  > /dev/null 2>&1 &


            {
              curl -s "https://api.api-ninjas.com/v1/horoscope?zodiac=gemini" \
                -H "X-Api-Key: $(pass api/zodiac)" \
                | jq -r '.horoscope' > $robin
            }  > /dev/null 2>&1 &

            wait

          printf "\033[1m\033[31m🤣 Joke\033[0m %s\n\n"   "$(cat "$joke")"
          printf "\033[1m\033[36m📚 Fact\033[0m %s\n\n"   "$(cat "$fact")"
          printf "\033[1m\033[34m🖋️ Quote\033[0m %s \033[1m%s\033[0m\n\n\n"  "$(cat "$quotecontent")" "$(cat "$quoteauthor")" | tr -d '"'
          printf "\033[1m✨ Horoscope\n\n\033[1m\033[33m♌ Marie\033[0m %s\n\n" "$(cat "$marie")"
          printf "\033[1m\033[35m♈ Wietske\033[0m %s\n\n" "$(cat "$wietske")"
          printf "\033[1m\033[32m♊ Robin\033[0m %s\n\n" "$(cat "$robin")"

          rm $joke $fact $quote $robin $marie $wietske
        fi

        export PATH="$HOME/.local/bin:$PATH:./"
        export TSPATH="${config.ft.bash.TSPATH}"
        export NGPATH="${config.ft.bash.NGPATH}"
        export PAGER='nvim +Man!'
        export EDITOR='nvim'
      '';
      shellAliases = {
        svi = "sudo -E -s nvim";
        sgit = "sudo -E -s git";
      };
    };
  };
}
