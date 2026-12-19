# Если сессия не интерактивная, ничего не делаем
[[ $- != *i* ]] && return

export EDITOR=helix
export VISUAL=helix
alias ls='ls --color=auto'
alias grep='grep --color=auto'

if [[ -t 1 ]]; then
    Bold=$(tput bold)
    White=$(tput setaf 7)
    Yellow=$(tput setaf 3)
    Green=$(tput setaf 2)
    Blue=$(tput setaf 4)
    Purple=$(tput setaf 5)
    Red=$(tput setaf 1)
    Reset=$(tput sgr0)
fi

how_manu_splits() {
    # 1. Получаем текущую ширину терминала
    local width=$(tput cols)
         
    # 2. Вычисляем текст по центру и нужное количество пробелов
    local center_text="Belash $(date +%H:%M:%S)"
    local padding=$(( (width - ${#center_text}) / 2 ))
    local spaces=""
    if [ $padding -gt 0 ]; then
        spaces=$(printf '%*s' "$padding" "")
    fi

    # 3. Оптимизированная генерация строки "TERMINAL..." под размер экрана
    local pattern="TERMINAL "
    local term_string=$(printf "%${width}s" "" | sed "s/ /$pattern/g" | cut -c 1-"$width")

    # 4. Применяем кастомный PS1 с исправленным экранированием цветов
    local basePs1="\[$Reset\]\[$Red\]${term_string}\n${spaces}\u \t\[$Purple\] \[$Blue\] \n\w:\[$Reset\]\[$Bold\]"
    PS1="\[\e]12;#00FF00\a\]${basePs1}"
}

#clearterm() {
#(       
#	while true; do
#        sleep 60
#    	clear
#	fastfetch
#done
#) &
#}

if [ ! -n "$TMUX" ]; then
    fastfetch
fi
# Исправлено: теперь вызывается функция отрисовки интерфейса
PROMPT_COMMAND=how_manu_splits

#if [[ $- == *i* ]]; then
#    clearterm
#fi

timer() {
	sleep "$1" && mpv ~/Загрузки/1779601949_mellstroy-samsung.mp3	
}

export BROWSER="zen-browser"

# Алиасы
alias sshconnect="ssh -p 22 belash@192.168.0.26"
alias zapret="cd ~/zapret-discord-youtube-linux && ./service.sh"
alias telegram="flatpak run org.telegram.desktop"
alias obs="flatpak run com.obsproject.Studio"
alias mcreator="cd ~/Загрузки/MCreator20262 && ./mcreator.sh"
alias mine-imator="cd ~/Загрузки/Mine-imator && ./Mine-imator"
alias document="onlyoffice-desktopeditors"
alias документ="onlyoffice-desktopeditors"
alias minecraft="prime-run flatpak run app.xmcl.voxelum"
alias cloudflare-on="warp-cli connect"
alias cloudflare-off="warp-cli disconnect"
alias dz="zen-browser -P homeworker https://dnevnik.ru/r/tambovskaya/userfeed"
alias torrent="qbittorrent"
alias modelbench="cd ~/Загрузки/'Modelbench 1.1.5' && wine Modelbench.exe"
alias convert-mkv='for f in *.mkv; do ffmpeg -i "$f" -c:v libx264 "${f%.mkv}.mp4"; done'
alias convert-avi='for f in *.avi; do ffmpeg -i "$f" -c:v libx264 "${f%.avi}.mp4"; done'
alias погода='cd ~ && java -jar weather.jar'
alias weather='cd ~ && java -jar weather.jar'
alias турурун='echo артур'
alias blank="yad --html --width=500 --height=500 --undecorated --title='WhiteWindow' --uri='data:text/html,<body style='background:white;'></body>' --no-buttons"
alias hx='helix'
source /usr/share/nvm/init-nvm.sh
alias discord='serein'
export PATH="/home/Belash/.local/bin:$PATH"
