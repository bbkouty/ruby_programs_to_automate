 # 🚀 Automatisations Ruby
 Deux petits programmes Ruby pour simplifier tes tâches quotidiennes :
1. Google Searcher → lancer une recherche Google directement depuis ton terminal.
2. Mkdiruby → créer automatiquement la structure complète d’un projet Ruby.
# 📥 Installation
Clone le projet sur ta machine :
````
git clone <lien github>
cd ruby_programs_to_automate
bundle install
````
Les scripts principaux sont :
- google_searcher.rb
- mkdiruby.rb

# ⚙️ Prérequis
````
sudo apt install xdg-utils   # Ubuntu/Debian
sudo dnf install xdg-utils   # Fedora
sudo pacman -S xdg-utils     # Arch
````
# 📌 1. Google Searcher
▶️ Utilisation
Lance une recherche Google directement :
````
ruby google_searcher.rb how to center a div
````
➡️ Cela ouvrira ton navigateur par défaut avec la recherche :
https://www.google.com/search?q=how+to+center+a+div

## ⚡ Alias pratique
Ajoute ceci dans ton ~/.bashrc ou ~/.zshrc :
````
alias search="ruby /chemin/vers/google_searcher.rb"
````
Recharge ton shell :
````
source ~/.bashrc
````
Puis utilise directement :
````
search ruby array join
````
# 📌 2. Mkdiruby
▶️ Utilisation
Crée un projet Ruby complet en une commande :
````
ruby mkdiruby.rb my_project
````
Le script va automatiquement :
- Créer le dossier my_project
- Créer un Gemfile avec rspec et dotenv
- Créer un fichier .env et l’ajouter à .gitignore
- Initialiser git
- Créer le dossier lib/
- Lancer rspec --init (création du dossier spec/)
- Créer un README.md de base
À la fin, tu as un projet Ruby clé en main. ✅
## 📂 Exemple d’arborescence générée
````
my_project/
├── Gemfile
├── .env
├── .gitignore
├── README.md
├── lib/
│   └── (tes fichiers Ruby ici, ex: my_project.rb)
├── spec/
│   ├── spec_helper.rb
│   └── (tes tests RSpec ici)
└── .rspec
````
## ⚡ Alias pratique
Ajoute ceci dans ton ~/.bashrc ou ~/.zshrc :
````
alias mkdiruby="ruby /chemin/vers/mkdiruby.rb"
````
Recharge ton shell :
````
source ~/.bashrc
````
Puis utilise directement :
````
mkdiruby blog_app
````
# 🛠️ Dépannage

- Erreur Launchy::CommandNotFoundError avec Google Searcher
→ Vérifie que xdg-utils est installé (sudo apt install xdg-utils).
