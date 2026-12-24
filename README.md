# jedcn.com

The source for jedcn.com: one static page and a few supporting files. It has no build step and no dependencies.

Everything in `public/` is the site, and it's uploaded as-is. Everything else (this README, `FAVICON.md`, the `justfile` and `scripts/`) stays in the repo.

Install [just](https://github.com/casey/just) with `brew install just`.

## Preview

Run `just preview` and visit http://localhost:8000.

## Deploy

Deploy credentials must be placed in a file named `~/.jedcn.com.rc`:

```shell
DEPLOY_HOST=the-server-where-jedcn.com-is-hosted
DEPLOY_USER=the-user-that-can-rsync-into-DEPLOY_HOST
```

Then:

- `just deploy --dry-run` shows what would be uploaded and deleted, without changing anything.
- `just deploy` makes `/home/public` on the server an exact copy of `public/`. **Files on the server that aren't in `public/` are deleted.**
