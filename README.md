# My Dotfiles
Інструкція для застосування моїх налаштувань 
## менеджер плагенів: oh-my-zhs
## список плагенів 
* git
* zsh-autosuggestions
* zsh-syntax-highlighting
* z
* sudo
* extract

1. Встановіть Oh My Zsh:
   ```bash
   sh -c "$(curl -fsSL [https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh](https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh))"
   ```
2. Клонуйте необхідні зовнішні плагіни:
   ```bash
   git clone [https://github.com/zsh-users/zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
   git clone [https://github.com/zsh-users/zsh-syntax-highlighting.git](https://github.com/zsh-users/zsh-syntax-highlighting.git) ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
   ```
3. завантажте конф файл:
   ```bash
   git clone https://github.com/zeroche22/dotfiles.git
   ```
4. створіть символічне посилання: 
   ```bash 
   ln -sf ~/dotfiles/.zshrc ~/.zshrc
   ```
5. перезавантажити термінал:
   ```bash
   source ~/.zshrc
   ```
