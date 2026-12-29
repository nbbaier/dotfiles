eval "$(/opt/homebrew/bin/brew shellenv)"
source ~/.orbstack/shell/init.zsh 2>/dev/null || :

# === PATH (consolidated) === #
# Lives here (not .zshenv) because /etc/zprofile's path_helper reorders PATH
# after .zshenv runs, pushing user dirs behind /usr/bin.
typeset -U path # auto-dedupe
path=(
	"$DOTFILES/bin"
	"$HOME/.local/bin"
	"$HOME/.bun/bin"
	"$HOME/.cache/.bun/bin"
	"$HOME/.deno/bin"
	"$CARGO_HOME/bin"
	"$GOPATH/bin"
	"$HOME/.opencode/bin"
	"$AMI_INSTALL/bin"
	"$HOME/.turso"
	"$HOME/.local/share/pnpm/bin"
	"$HOME/.local/bin/google-cloud-sdk/bin"
	"$HOMEBREW_PREFIX"/opt/{sqlite,postgresql@17,curl,trash}/bin
	$path
)
export PATH
