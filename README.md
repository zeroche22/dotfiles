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


# Infrastructure as Code: Terraform AWS & Cloudflare Setup

Цей проект автоматизує створення мережевої інфраструктури в AWS з делегуванням домену через Cloudflare.

##  Архітектура
Проект створює наступні ресурси:
- **AWS Route53**: Hosted Zone для піддомену `dev.shallom.tech`.
- **EC2 Instances**: 
    - `web_server`: Публічний сервер (доступ по HTTP/HTTPS).
    - `app_server`: Внутрішній сервер (доступний лише з `web_server` на порт 8080).
- **Security Groups**: Налаштовані правила доступу згідно з принципом найменших привілеїв.
- **DNS**: Автоматичне делегування NS-записів з Cloudflare до AWS.



##  Як почати

### 1. Підготовка
Переконайтеся, що у вас встановлені:
- [Terraform](https://www.terraform.io/downloads)
- [AWS CLI](https://aws.amazon.com/cli/) (налаштований через `aws configure`)

### 2. Налаштування змінних
Створіть файл `terraform.tfvars` та додайте ваші дані:
```hcl
cloudflare_token      = "ваш_символьний_токен"
cloudflare_zone_id    = "ваш_zone_id"
cloudflare_account_id = "ваш_account_id"
domain_name           = "shallom.tech"
```
### 3. запуск
```bash
terraform init && terraform import cloudflare_zone.main <ваш_zone_id> && terraform plan && terraform apply```