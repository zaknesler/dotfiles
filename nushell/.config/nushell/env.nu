# Nushell config
# version = "0.114.0"

# Ensure XDG variables are set
$env.XDG_CACHE_HOME = ($env.HOME | path join ".cache")
$env.XDG_CONFIG_HOME = ($env.HOME | path join ".config")
$env.XDG_DATA_HOME = ($env.HOME | path join ".local" "share")
$env.XDG_STATE_HOME = ($env.HOME | path join ".local" "state")

if ($env | get -o XDG_RUNTIME_DIR | is-empty) {
  $env.XDG_RUNTIME_DIR = ($env.XDG_CACHE_HOME | path join "runtime")
}

use ($nu.config-path | path dirname | path join 'config' 'prompt.nu') [create_left_prompt, create_right_prompt]

$env.PROMPT_COMMAND = {|| create_left_prompt }
$env.PROMPT_COMMAND_RIGHT = {|| create_right_prompt }

let prompt_color = (ansi deepskyblue4b)
let arrow = (char black_right_pointing_triangle)

$env.PROMPT_INDICATOR = {|| [ $prompt_color $arrow (char space) ] | str join }
$env.PROMPT_INDICATOR_VI_INSERT = {|| [ $prompt_color $arrow (char space) ] | str join }
$env.PROMPT_INDICATOR_VI_NORMAL = {|| [ $prompt_color $arrow (char space) ] | str join }
$env.PROMPT_MULTILINE_INDICATOR = {|| "::: " }

# Directories to search for scripts when calling source or use
$env.NU_LIB_DIRS = [
  ($nu.config-path | path dirname | path join 'scripts')
  ($nu.config-path | path dirname | path join 'config')
  ($nu.config-path | path dirname | path join 'custom')
]

# Directories to search for plugin binaries when calling register
$env.NU_PLUGIN_DIRS = [
  ($nu.config-path | path dirname | path join 'plugins')
]

# XDG Directories
# https://wiki.archlinux.org/title/XDG_Base_Directory
$env.AWS_CONFIG_FILE = ($env.XDG_CONFIG_HOME | path join "aws" "config")
$env.AWS_SHARED_CREDENTIALS_FILE = ($env.XDG_CONFIG_HOME | path join "aws" "credentials")
$env.AZURE_CONFIG_DIR = ($env.XDG_CONFIG_HOME | path join "azure")
$env.BASH_COMPLETION_USER_FILE = ($env.XDG_CONFIG_HOME | path join "bash-completion" "bash_completion")
$env.BLEND_HOME = ($env.XDG_CONFIG_HOME | path join "blend")
$env.BUNDLE_USER_CACHE = ($env.XDG_CACHE_HOME | path join "bundle")
$env.BUNDLE_USER_CONFIG = ($env.XDG_CONFIG_HOME | path join "bundle")
$env.BUNDLE_USER_PLUGIN = ($env.XDG_DATA_HOME | path join "bundle")
$env.CARGO_HOME = ($env.XDG_DATA_HOME | path join "cargo")
$env.CLAUDE_CONFIG_DIR = ($env.XDG_CONFIG_HOME | path join "claude")
$env.COMPOSER_HOME = ($env.XDG_DATA_HOME | path join "composer")
$env.CONDARC = ($env.XDG_CONFIG_HOME | path join "conda" "condarc")
$env.COPILOT_HOME = ($env.XDG_CONFIG_HOME | path join "copilot")
$env.CUDA_CACHE_PATH = ($env.XDG_CACHE_HOME | path join "nv")
$env.DENO_DIR = ($env.XDG_DATA_HOME | path join "deno")
$env.DISCORD_USER_DATA_DIR = $env.XDG_DATA_HOME
$env.FFMPEG_DATADIR = ($env.XDG_CONFIG_HOME | path join "ffmpeg")
$env.FNM_DIR = ($env.XDG_DATA_HOME | path join "fnm")
$env.GEM_HOME = ($env.XDG_DATA_HOME | path join "gem")
$env.GEM_SPEC_CACHE = ($env.XDG_CACHE_HOME | path join "gem")
$env.GHCUP_USE_XDG_DIRS = "true"
$env.GNUPGHOME = ($env.XDG_DATA_HOME | path join "gnupg")
$env.GOMODCACHE = ($env.XDG_CACHE_HOME | path join "go" "mod")
$env.GOPATH = ($env.HOME | path join "code" "go")
$env.GRADLE_USER_HOME = ($env.XDG_DATA_HOME | path join "gradle")
$env.GTK2_RC_FILES = ($env.XDG_CONFIG_HOME | path join "gtk-2.0" "gtkrc")
$env.GTK_RC_FILES = ($env.XDG_CONFIG_HOME | path join "gtk-1.0" "gtkrc")
$env.HISTFILE = ($env.XDG_STATE_HOME | path join "bash" "history")
$env.INPUTRC = ($env.XDG_CONFIG_HOME | path join "readline" "inputrc")
$env.IPYTHONDIR = ($env.XDG_CONFIG_HOME | path join "jupyter")
$env.JUPYTER_CONFIG_DIR = ($env.XDG_CONFIG_HOME | path join "jupyter")
$env.KDEHOME = ($env.XDG_CONFIG_HOME | path join "kde")
$env.MACHINE_STORAGE_PATH = ($env.XDG_DATA_HOME | path join "docker-machine")
$env.MAVEN_ARGS = $"--settings ($env.XDG_CONFIG_HOME | path join 'maven' 'settings.xml')"
$env.MAVEN_OPTS = $"-Dmaven.repo.local=($env.XDG_DATA_HOME | path join 'maven' 'repository')"
$env.MIX_XDG = "true"
$env.MYSQL_HISTFILE = ($env.XDG_STATE_HOME | path join "mysql" "history")
$env.NODE_REPL_HISTORY = ($env.XDG_STATE_HOME | path join "node_repl_history")
$env.NPM_CONFIG_USERCONFIG = ($env.XDG_CONFIG_HOME | path join "npm" "npmrc")
$env.NUGET_PACKAGES = ($env.XDG_CACHE_HOME | path join "NuGetPackages")
$env.NVM_DIR = ($env.XDG_DATA_HOME | path join "nvm")
$env.OLLAMA_MODELS = ($env.XDG_DATA_HOME | path join "ollama" "models")
$env.OMNISHARPHOME = ($env.XDG_CONFIG_HOME | path join "omnisharp")
$env.PASSWORD_STORE_DIR = ($env.XDG_DATA_HOME | path join "pass")
$env.PGPASSFILE = ($env.XDG_CONFIG_HOME | path join "pg" "pgpass")
$env.PGSERVICEFILE = ($env.XDG_CONFIG_HOME | path join "pg" "pg_service.conf")
$env.PHP_HISTFILE = ($env.XDG_STATE_HOME | path join "php" "history")
$env.PLTUSERHOME = ($env.XDG_DATA_HOME | path join "racket")
$env.PM2_HOME = ($env.XDG_CONFIG_HOME | path join "pm2")
$env.PNPM_HOME = ($env.XDG_DATA_HOME | path join "pnpm")
$env.PSQL_HISTORY = ($env.XDG_STATE_HOME | path join "psql_history")
$env.PSQLRC = ($env.XDG_CONFIG_HOME | path join "pg" "psqlrc")
$env.PYENV_ROOT = ($env.XDG_DATA_HOME | path join "pyenv")
$env.PYTHON_HISTORY = ($env.XDG_STATE_HOME | path join "python_history")
$env.PYTHONPYCACHEPREFIX = ($env.XDG_CACHE_HOME | path join "python")
$env.PYTHONUSERBASE = ($env.XDG_DATA_HOME | path join "python")
$env.RBENV_ROOT = ($env.XDG_DATA_HOME | path join "rbenv")
$env.REDISCLI_HISTFILE = ($env.XDG_STATE_HOME | path join "redis" "rediscli_history")
$env.RIPGREP_CONFIG_PATH = ($env.XDG_CONFIG_HOME | path join "ripgrep" "config")
$env.RLWRAP_HOME = ($env.XDG_DATA_HOME | path join "rlwrap")
$env.RUFF_CACHE_DIR = ($env.XDG_CACHE_HOME | path join "ruff")
$env.RUSTUP_HOME = ($env.XDG_DATA_HOME | path join "rustup")
$env.SOLARGRAPH_CACHE = ($env.XDG_CACHE_HOME | path join "solargraph")
$env.SQLITE_HISTORY = ($env.XDG_STATE_HOME | path join "sqlite_history")
$env.STARSHIP_CACHE = ($env.XDG_CACHE_HOME | path join "starship")
$env.STARSHIP_CONFIG = ($env.XDG_CONFIG_HOME | path join "starship.toml")
$env.TASKDATA = ($env.XDG_DATA_HOME | path join "task")
$env.TASKRC = ($env.XDG_CONFIG_HOME | path join "task" "taskrc")
$env.TEXMFCONFIG = ($env.XDG_CONFIG_HOME | path join "texlive" "texmf-config")
$env.TEXMFHOME = ($env.XDG_DATA_HOME | path join "texmf")
$env.TEXMFVAR = ($env.XDG_CACHE_HOME | path join "texlive" "texmf-var")
$env.VITE_PLUS_HOME = ($env.XDG_CONFIG_HOME | path join "vite-plus")
$env.WGETRC = ($env.XDG_CONFIG_HOME | path join "wgetrc")
$env.WORKON_HOME = ($env.XDG_DATA_HOME | path join "virtualenvs")
$env.ZDOTDIR = ($env.XDG_CONFIG_HOME | path join "zsh")

# Docker
# $env.DOCKER_CONFIG = ($env.XDG_CONFIG_HOME | path join "docker")
$env.DOCKER_BUILDKIT = "1"

# Defaults
$env.EDITOR = "nvim"
$env.VISUAL = "nvim"
$env.SYSTEMD_EDITOR = "nvim"
$env.EDIR_EDITOR = 'zed --wait'

# Node
$env.NODE_REPL_HISTORY_SIZE = "32768"
$env.NODE_REPL_MODE = "sloppy"
$env.NVM_AUTO_USE = true

# Make Python use UTF-8 encoding for output to stdin, stdout, and stderr
$env.PYTHONIOENCODING = "UTF-8"

# Highlight section titles in manual pages
$env.LESS_TERMCAP_md = (ansi yellow)

# Do not use a less history file
$env.LESSHISTFILE = "-"

# Don’t clear the screen after quitting a manual page
$env.MANPAGER = "less -X"

# Avoid issues with `gpg` as installed via Homebrew
# https://stackoverflow.com/a/42265848/96656
$env.GPG_TTY = (is-terminal --stdin)

# Path configuration
def --env path-add [dir: string, --append (-a)] {
  if $append {
    $env.PATH = ($env.PATH | append ($dir | path expand --no-symlink) | uniq)
  } else {
    $env.PATH = ($env.PATH | prepend ($dir | path expand --no-symlink) | uniq)
  }
}

# Go
if not ($env | get -o GOPATH | is-empty) {
  path-add -a ($env.GOPATH | path join "bin")
}

if not ($env | get -o GOROOT | is-empty) {
  path-add -a ($env.GOROOT | path join "bin")
}

# Mac OS
if $nu.os-info.name == "macos" {
  path-add ($env.HOME | path join "Library" "Application Support" "Herd" "bin")
  path-add "/usr/local/opt/coreutils/libexec/gnubin"
  path-add "/usr/local/opt/openjdk/bin"
  path-add "/opt/homebrew/opt/llvm/bin"
  path-add "/opt/homebrew/bin"
  path-add "/opt/homebrew/opt/java/bin"
  path-add "/opt/homebrew/opt/postgresql@18/bin"
  path-add "/opt/homebrew/opt/ruby/bin"

  $env.JAVA_HOME = "/opt/homebrew/opt/java"
  $env.JDK_HOME = "/opt/homebrew/opt/java"
  $env.LIBRARY_PATH = "/opt/homebrew/lib"
  $env.CPATH = "/opt/homebrew/include"
}

# Linux
if $nu.os-info.name == "linux" {
  $env.JAVA_HOME = "/usr/lib/jvm/default-java"
  $env.CLASSPATH = "/usr/share/java/gtk.jar:."
}

# Unix-like
if $nu.os-info.family == "unix" {
  path-add -a "/usr/local/bin"
  path-add -a "/usr/local/go/bin"
  path-add -a "/usr/sbin"
}

# Windows
if $nu.os-info.name == "windows" {
  $env.CMAKE_GENERATOR = "Ninja"
}

# Local binaries
path-add ($env.PNPM_HOME | path join "bin")
path-add ($env.HOME | path join ".local" "bin")
path-add ($env.HOME | path join ".local" "scripts")
path-add ($env.XDG_DATA_HOME | path join "npm" "bin")
path-add ($env.XDG_DATA_HOME | path join "deno" "bin")
path-add ($env.XDG_DATA_HOME | path join "cargo" "bin")
path-add ($env.XDG_DATA_HOME | path join "pyenv" "bin")
path-add ($env.XDG_DATA_HOME | path join "python" "bin")
