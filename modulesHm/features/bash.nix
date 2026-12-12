{
  pkgs,
  lib,
  config,
  ...
}:
{
  options = {
    ft.bash.enable = lib.mkEnableOption "enables bash";
    ft.bash.greeting = lib.mkOption {
      default = true;
      type = lib.types.bool;
      description = "show the startup greeting, which reads API keys with pass";
    };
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
    programs.bash = lib.mkIf config.ft.bash.enable {
      enable = true;
      enableCompletion = true;
      bashrcExtra = ''
        ${lib.optionalString config.ft.bash.greeting ''
        if [[ $- == *i* ]] && [[ -z "$BASHEXTRARAN" ]]; then
          export BASHEXTRARAN="1"
          clear
          printf "\033[1m🌞 Greetings on this beautiful %s!\033[0m\n\n" "$(LC_TIME=C date +%A)"

          rm -f ~/.gnupg/**/*.lock

          joke="$(mktemp)"
          fact="$(mktemp)"
          quote="$(mktemp)"
          marie="$(mktemp)"
          wietske="$(mktemp)"
          robin="$(mktemp)"

          curl -s "https://api.api-ninjas.com/v1/dadjokes" \
            -H "X-Api-Key: $(timeout 20s pass api/dadjokes)" \
            | jq -r '.[0].joke' > $joke &

          {
            curl -s "https://api.api-ninjas.com/v1/factoftheday" \
              -H "X-Api-Key: $(timeout 20s pass api/fact)" \
              | jq -r '.[0].fact' > $fact &

            curl -s "https://api.api-ninjas.com/v2/quoteoftheday" \
              -H "X-Api-Key: $(timeout 20s pass api/quote)" \
              | jq '.[0]' > $quote &

            curl -s "https://api.api-ninjas.com/v1/horoscope?zodiac=leo" \
              -H "X-Api-Key: $(timeout 20s pass api/zodiac)" \
              | jq -r '.horoscope' > $marie &

            curl -s "https://api.api-ninjas.com/v1/horoscope?zodiac=aries" \
              -H "X-Api-Key: $(timeout 20s pass api/zodiac)" \
              | jq -r '.horoscope' > $wietske &

            curl -s "https://api.api-ninjas.com/v1/horoscope?zodiac=gemini" \
              -H "X-Api-Key: $(timeout 20s pass api/zodiac)" \
              | jq -r '.horoscope' > $robin &

            wait
          }

          cache=$(mktemp)
          jq -n \
            --rawfile joke $joke \
            --rawfile fact $fact \
            --slurpfile quote $quote \
            --rawfile marie $marie \
            --rawfile wietske $wietske \
            --rawfile robin $robin \
            '{
              joke: $joke,
              fact: $fact,
              quote: $quote,
              marie: $marie,
              wietske: $wietske,
              robin: $robin
            }' > $cache

          rm -f $joke $fact $quote $marie $wietske $robin

          joke=$(jq -r '.joke' $cache)
          fact=$(jq -r '.fact' $cache)
          quotecontent=$(jq -r '.quote.[0].quote' $cache)
          quoteauthor=$(jq -r '.quote.[0].author' $cache)
          marie=$(jq -r '.marie' $cache)
          wietske=$(jq -r '.wietske' $cache)
          robin=$(jq -r '.robin' $cache)

          printf "\033[1m\033[31m🤣 Joke\033[0m %s\n\n" "$joke" | fold -w 80 -s
          printf "\033[1m\033[36m📚 Fact\033[0m %s\n\n" "$fact" | fold -w 80 -s
          printf "\033[1m\033[34m🖋️ Quote\033[0m %s \033[1m%s\033[0m\n\n\n" "$quotecontent" "$quoteauthor" | fold -w 80 -s
          printf "\033[1m✨ Horoscope\n\n\033[1m\033[33m♌ Marie\033[0m %s\n\n" "$marie" | fold -w 80 -s
          printf "\033[1m\033[35m♈ Wietske\033[0m %s\n\n" "$wietske" | fold -w 80 -s
          printf "\033[1m\033[32m♊ Robin\033[0m %s\n\n" "$robin" | fold -w 80 -s

          rm -f $cache
        fi
        ''}

          export PATH="$HOME/.local/bin:$HOME/go/bin:$PATH:./"
          export TSPATH="${config.ft.bash.TSPATH}"
          export NGPATH="${config.ft.bash.NGPATH}"
          export PAGER='nvim +Man!'
          export EDITOR='nvim'

          fire() {
            # I have to do that because two firefox instances cannot share the same profiles
            pkill firefox
            timeout "$1" firefox "''${@:2}" 2>&1 > /dev/null & disown
          }
      '';
      shellAliases = {
        svi = "sudo -E -s nvim";
        sgit = "sudo -E -s git";
        sshart = "ssh-keygen -lv -f -";
        d2export = "docker run -v $(pwd):/home/debian/src/ -v $HOME/cache:/home/ubuntu/.cache --user $(id -u):$(id -g) terrastruct/d2 "; # This is because puppeter and so on and so forth is a pain to install on nixos
        # TODO replace docker by podman
        gpt = "ollama run gemma2:2B";
        gptcode = "ollama run qwen2.5-coder:1.5B";
        android-mirror = "scrcpy --render-driver=opengl --keyboard=uhid --turn-screen-off";

      };
    };
  };
}
