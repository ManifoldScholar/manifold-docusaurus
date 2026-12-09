# Manifold Documentation

## Background

Prior to 2020, the Manifold team used Jekyll to publish platform documentation. In late 2020, the team decided to transition all documentation to Docusaurus.

## Installation

The Node and [pnpm](https://pnpm.io) versions are pinned in `mise.toml` and installed with [mise](https://mise.jdx.dev). [Install mise](https://mise.jdx.dev/getting-started.html), then run the following from the root of the repository:

```
$ mise trust
$ mise install
$ pnpm install
```

`mise install` installs the pinned Node and pnpm; `pnpm install` installs the site's dependencies.

### Changing the Node or pnpm version

1. Edit `node_version` or `pnpm_version` in `mise.toml`.
2. Run `mise install`. A postinstall hook (`mise/tasks/sync-tool-versions`) updates `packageManager` and `engines.node` in `package.json` and the `FROM` line in the `Dockerfile` to match.
3. Run `pnpm install` (this may update `pnpm-lock.yaml`) and commit everything together.

CI installs the same versions from `mise.toml` through `.github/actions/setup`.

## Local Development

### Starting Docusaurus

```
$ pnpm start
```

This command (also available as `pnpm dev`) starts a local development server and opens a browser window. Most changes are reflected live without having to restart the server.

If your local enviroment does not start as expected and your Terminal reports that it cannot find a module, rerun the installation command from the top directory of your documentation repository: `$ pnpm install`.

### Docker

As an alternative to installing mise, Node and pnpm locally, you can run the development server in Docker. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/) and make sure it is running, then start the site from the root of the repository:

```
$ docker compose up -d
```

The site will be available at [http://localhost:3000](http://localhost:3000). The project directory is bind-mounted into the container, so most changes are reflected live without restarting. Node dependencies are installed automatically on startup and kept in a named volume. The container will also appear in the Docker Desktop app under Containers, where it can be stopped, restarted, or have its logs inspected.

### Build

```
$ pnpm build
```

This command generates static content into the `build` directory and can be served using any static contents hosting service.

### Comparing builds (e.g. for Dependabot PRs)

Pull requests don't get preview deploys. To see what one actually changes in
the built site, run:

```
$ scripts/compare-build.sh <pr-number>           # compare against origin/main
$ scripts/compare-build.sh <pr-number> --serve   # then serve base on :3001, PR on :3002
```

It builds both versions in temporary git worktrees, so your checkout isn't
touched. It then reports whether typecheck and the build pass on each side,
which build warnings appear or disappear, and changes to the compiled CSS and
to each page's HTML. If nothing changed, the update has no effect on the
built site. Run `scripts/compare-build.sh --help` for all options.

### Deploy

Every push to the `main` branch builds the site and deploys it to GitHub
Pages through the `build and deploy docs site` GitHub Actions workflow
(`.github/workflows/documentation.yml`). Pull requests into `main` run the
same build as a check but do not deploy.

To redeploy without pushing a commit, open the workflow in the repository's
**Actions** tab and choose **Run workflow** on `main`.

The current state of the `main` branch is always visible at [https://manifoldscholar.github.io/manifold-docusaurus/](https://manifoldscholar.github.io/manifold-docusaurus/)

### Basic CLI Workflow

1. Check your status relative to main: `$ git status`.
2. Create a new branch, using your initials as a prefix followed by a slash and the issue number for the section of documentation you're addressing: `git checkout -b xx/99`.
3. Stage the file or files you’ve modified: `git add filename.md`.
4. Commit your changes with a brief but meaningful commit message: `git commit -m "Commit message"`.
5. Push your commit from your local the remote repo using the name of the branch you created: `git push origin xx/99`.
6. Navigate your browser to the repo and create a pull request for the branch you just pushed: https://github.com/ManifoldScholar/manifold-docusaurus.
7. Update your local environment with these commands:
   - `git checkout main`
   - _If_ you made changes to other files you didn’t include with your commit, next run `git stash`. This will stash your changes in a safe space, which you can apply in a moment.
   - `git fetch && git rebase origin/main`
   - _If_ you stashed files, you can now reapply those adjustments by running `git stash apply`.
8. Return to step 1 and begin work on another section.

### Other Common CLI Commands

To switch branches without creating a new one, simply omit the `-b` flag from the checkout command above: `git checkout xx/99`.

## Best Practice

### Docusaurus Features

For common formatting options that aren’t covered below, see the Docusaurus documentation for suggestions and guidance: https://v2.docusaurus.io/docs/markdown-features/.

### Linking

When linking from one section of documentation to another, use relative links that point to the target Markdown source files.

```
../../folder-name/filename.md
```

### Style

- Capitalize Manifold-specific terms like _Projects,_ _Texts_, _Resources,_ _Resource Collections_, _Manifold Reader_ when used in the context of the application.
- Use quotation marks around terms and phrases when used to describe input or values for fields in the backend.
- Format field names as code.

> Adjust the Text record’s `Title` field to read “Manifold Rocks!”

### Images

We are not yet ready to insert images, but we can include placeholders for visual content we want to include, formatted as

```
<placeholder
  description=""
  caption=""
  alt=""
/>
```

When we are ready to insert images, we will them using JSX instead of Markdown formatting:

```jsx
<img src={require('./assets/docusaurus-asset-example-banner.png').default} />
```
