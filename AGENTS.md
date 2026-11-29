# Project: talos-landing

Landing page for `taloslab.cc` — Flask SSR + HTMX + TailwindCSS v4.

## Stack

- **Backend**: Flask + Gunicorn
- **Frontend**: Jinja2 SSR + HTMX + TailwindCSS v4 + AlpineJS
- **Data**: Kubernetes API — nodes, metrics, ArgoCD Applications, Crossplane XR Apps, HTTPRoutes
- **Design**: palette « Xénon » — tokens dans `app/static/css/input.css`, palette de la chaîne dans `~/youtube-studio/brand/tokens.css`

## Pitfalls and rules

- CI auto-increments the patch version when a tag already exists: do not bump `pyproject.toml` manually for consecutive patch changes.
