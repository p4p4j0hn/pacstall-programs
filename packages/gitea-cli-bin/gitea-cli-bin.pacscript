maintainer=("John Schmidt p4p4j0hn <john@schmidthaus.rocks>")

pkgname=("gitea-cli-bin")
arch=('amd64' 'arm64')
pkgver="0.11.1"
pkgrel="1"
provides='tea'
url='https://gitea.com/gitea/tea'

__binary="${provides}-${pkgver}-linux-${CARCH}"
source=("https://gitea.com/gitea/tea/releases/download/v${pkgver}/${__binary}.xz")
sha256sums_amd64=("6dcd0667d24101cc76c7bcc329a9152d051b6ed3cceed843c53748700fc68bac")
sha256sums_arm64=("3cfe68023f1008a060affd241445dc210146a3bddd49165641c63ad421ff04f6")

pkgdesc="Command line tool to interact with Gitea servers."
license=('MIT')

build() {
  chmod 755 "./${__binary}"
  "./${__binary}" completion bash > tea_completion.bash
  "./${__binary}" completion zsh > tea_completion.zsh
  "./${__binary}" completion fish > tea_completion.fish
  "./${__binary}" man --out tea.man
}

package() {
  install -Dm755 "${__binary}" "${pkgdir}/usr/bin/${provides}"
  install -Dm644 tea_completion.bash "${pkgdir}/usr/share/bash-completion/completions/_tea"
  install -Dm644 tea_completion.zsh "${pkgdir}/usr/share/zsh/vendor-completions/_tea"
  install -Dm644 tea_completion.fish "${pkgdir}/usr/share/fish/completions/tea.fish"
  install -Dm644 tea.man "${pkgdir}/usr/share/man/man1/tea.1"
}
