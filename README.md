# jedcn.com

The source for jedcn.com: one static `index.html` with inline CSS. It has no build step and no dependencies.

## Preview

Open `index.html` in a browser, or serve it locally with `just preview` and visit http://localhost:8000.

Install [just](https://github.com/casey/just) with `brew install just`.

## Deploy

Deploy credentials must be placed in a file named `~/.jedcn.com.rc`:

```shell
DEPLOY_HOST=the-server-where-jedcn.com-is-hosted
DEPLOY_USER=the-user-that-can-rsync-into-DEPLOY_HOST
```

Once this is created, run `just deploy`.
