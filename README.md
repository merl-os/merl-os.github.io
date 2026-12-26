# MerlOS website

The website of [MerlOS](https://github.com/merl-os/merlon-os), in English and Spanish. It is a static site made with
[Zola](https://www.getzola.org), without JavaScript, cookies or anything loaded from other servers.

## Commands

You need Podman.

```sh
scripts/dev.sh serve    # http://127.0.0.1:1111, updated as you save
scripts/dev.sh build    # leaves the site in build/site
scripts/dev.sh check
scripts/shots.sh <folder> [en-light|en-dark|es-light|es-dark]   # captures the desktop and the apps, all four without arguments
scripts/images.sh <folder>                                      # turns those captures into static/img
```

`shots.sh` starts throwaway Plasma sessions, with a made-up account, computer and network, so nothing of whoever runs it gets into
the pictures; look at them all the same before publishing. It uses what is built in the repositories next to this one: the RPMs of
`merlon-control-panel`, `merlon-theme`, `merlon-taskmanager` and `merlon-defender`, and the build of `merlon-mpv`. With
`SECURITY_UI=<folder>` it takes the interface of Security from another copy of its repository, with `SECURITY_CTL=<file>` its `aegisctl`, and with
`ONLY=security` it takes only the pictures of Security. The first time it downloads the films.

Security is shown on an example computer with every protection turned on (`scripts/protected`): it writes its own configuration, and
the services and the kernel give simulated answers. Its checks decide what is seen, and the page has to say that it is an example.

| File | Contents |
| --- | --- |
| `content/_index.md`, `content/_index.es.md` | All the text, one file per language. Both need the same keys |
| `templates/index.html` | The page. `shot.html` is a screenshot, in the language and theme of the reader, and `features.html` a list of things with their icons |
| `templates/404.html` | The page for addresses that do not exist, in both languages |
| `static/site.css` | The style: colours of the desktop, light and dark |
| `static/logo.svg` | The logo. `logo-small.svg` is the one for 16 to 24 pixels |
| `static/icons` | Icons, copied from the other repositories. Those in `feature` are Fluent icons, tinted by the style |
| `static/img` | Wallpapers, also copied, and in `en` and `es` the screenshots, made with `scripts/shots.sh` |

## Publishing

`.github/workflows/site.yml` builds and checks the site in each pull request, and publishes what is in `main` with GitHub Pages. Its
settings have to say *Source: GitHub Actions*. The address is `base_url`, in `config.toml`.

## The names of others

MerlOS is derived from Fedora, whose [trademark guidelines](https://docs.fedoraproject.org/en-US/legal/trademarks/) say how to
tell it: “Fedora Remix”, the notice that it is neither provided nor supported by the Fedora Project, the link to the original
and the line about trademarks in the footer. Do not remove them, and do not use the logos of Fedora, KDE or Microsoft.

## Licence

GPL-3.0-or-later. The Selawik font keeps its own (`static/fonts/LICENSE.txt`), and so do the Fluent icons (MIT, © Microsoft).
The films in the screenshots are Sintel and Big Buck Bunny, © Blender Foundation, CC BY 3.0: the page has to say so.
