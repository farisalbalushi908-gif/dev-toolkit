# Dev Toolkit

A practical collection of reusable files for starting and maintaining software projects. It includes setup checks, sensible ignore rules, GitHub templates, a project checklist, and a ready-to-adapt CI workflow.

## What's included

| File or folder | Purpose |
| --- | --- |
| `scripts/check-setup.sh` | Checks common development tools and shows installed versions. |
| `scripts/new-next-app.sh` | Creates a Next.js app with TypeScript, Tailwind CSS, and ESLint. |
| `.gitignore` | Ignores dependencies, builds, local environment files, logs, and OS clutter. |
| `.editorconfig` | Keeps basic formatting consistent across editors. |
| `.env.example` | Documents common environment variables without storing secrets. |
| `templates/nextjs-ci.yml` | A GitHub Actions workflow you can copy into a Next.js project. |
| `docs/PROJECT_CHECKLIST.md` | A checklist for taking a project from idea to release. |
| `.github/` | Bug report, feature request, and pull request templates. |

## Quick start

Clone the toolkit:

```bash
git clone https://github.com/farisalbalushi908-gif/dev-toolkit.git
cd dev-toolkit
```

Check your local development setup:

```bash
bash scripts/check-setup.sh
```

Create a new Next.js application:

```bash
bash scripts/new-next-app.sh my-app
```

## Use the CI template

In a Next.js repository, copy `templates/nextjs-ci.yml` to:

```text
.github/workflows/ci.yml
```

The template runs install, type checking, linting, and a production build on pushes and pull requests. Adjust the Node.js version or package manager when your project needs something different.

## Environment variables

Copy `.env.example` to `.env` in your own project and replace the placeholders locally. Never commit real passwords, API keys, tokens, or production secrets.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Keep additions small, reusable, and documented.

## License

Released under the [MIT License](LICENSE).
