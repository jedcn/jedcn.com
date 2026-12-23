# jedcn.com

The source for jedcn.com: one static `index.html` with inline CSS. It has no build step and no dependencies.

## Preview

Open `index.html` in a browser, or serve it locally:

```shell
python3 -m http.server 8000
```

Then visit http://localhost:8000.

## Deploy

Deploying is kept separate from this repo. Any static host can serve `index.html` as-is.
