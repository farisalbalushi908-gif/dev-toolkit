# Project Checklist

Use this as a lightweight path from idea to release. Skip items that genuinely do not apply.

## 1. Define the idea

- [ ] Write the problem in one sentence.
- [ ] Identify who the project is for.
- [ ] Choose the smallest useful first version.
- [ ] List what is explicitly out of scope.
- [ ] Define one clear sign that the first version works.

## 2. Set up the project

- [ ] Create a repository with a clear name and description.
- [ ] Add a README with setup and run commands.
- [ ] Add `.gitignore`, `.editorconfig`, and a license.
- [ ] Create `.env.example` without real secrets.
- [ ] Confirm the default branch and Git identity.

## 3. Build safely

- [ ] Keep changes small and commits understandable.
- [ ] Validate user input at system boundaries.
- [ ] Keep secrets out of source code and screenshots.
- [ ] Add error handling and useful loading/empty states.
- [ ] Test the main user workflow, not just individual functions.

## 4. Verify quality

- [ ] Run formatting, type checking, linting, and tests.
- [ ] Run a clean production build.
- [ ] Check mobile and desktop layouts for user-facing apps.
- [ ] Check keyboard navigation and basic accessibility.
- [ ] Review dependency and environment requirements.
- [ ] Add CI using `templates/nextjs-ci.yml` when appropriate.

## 5. Release and maintain

- [ ] Document deployment and rollback steps.
- [ ] Confirm production environment variables separately.
- [ ] Test the deployed main workflow.
- [ ] Record known limitations and next steps.
- [ ] Back up important data before schema or destructive changes.
