[![Varbase](https://raw.githubusercontent.com/Vardot/varbase/11.0.x/images/varbase-logo.png)](https://www.drupal.org/project/varbase)

# Varbase Starter
[![pipeline status](https://git.drupalcode.org/project/varbase_starter/badges/2.0.x/pipeline.svg)](https://git.drupalcode.org/project/varbase_starter/-/pipelines)
[![Varbase Starter](https://img.shields.io/badge/Varbase%20Starter-1.0.x--dev-0d6efc?labelColor=001d38&style=flat-square)](https://git.drupalcode.org/project/varbase_starter/-/pipelines?ref=1.0.x)
[![Automated Functional Testing](https://git.drupalcode.org/project/varbase_project/badges/11.0.x/pipeline.svg)](https://git.drupalcode.org/project/varbase_project/-/pipelines)

A starter site template recipe for Varbase, providing a modern recipe-first approach to initializing Varbase sites.

> **2.0.x is the Drupal 12 line** (`2.0.x-dev`, no release yet). Use 1.0.x on Drupal 11.
> Drupal CMS and the Drupal CMS recipes have no Drupal 12 release yet, so 2.0.x installs on
> `drupal/recommended-project:^12` once its dependencies resolve.

## Overview

Varbase Starter builds on [Drupal CMS Starter](https://www.drupal.org/project/drupal_cms_starter) and assembles a complete site with essential Varbase features through the Recipe Installer Kit.

## Included Features

This recipe bundles:

- **Drupal CMS Core**: Admin UI, Anti-spam, Authentication, Blog, Forms, Media, Privacy, SEO tools
- **Varbase Base**: Admin interface and theming foundation
- **Email**: Easy Email Express integration
- **Theme**: Vartheme BS5 (Bootstrap 5)
- **Utilities**: Project Browser for managing extensions

## Default Configuration

- Front page: `/home`
- 404 page: `/404`
- Default theme: Vartheme BS5
- Blog featured images: Required
- Canvas components: Available for all content types
- Contact form: Modal confirmation
- Page menus: Main, Footer, Utility

## Install on Drupal 12

```bash
composer create-project drupal/recommended-project:^12 PROJECT_DIR_NAME
cd PROJECT_DIR_NAME
composer require drupal/varbase_starter:2.0.x-dev
```

The `2.0.x-dev` branch needs dev stability first; tagged releases do not:

```bash
composer config minimum-stability dev
composer config prefer-stable true
composer require drupal/varbase_starter:2.0.x-dev
```

Then install the site in the browser and choose **Varbase Starter** in the *Choose a site template* step,
or with core's `dr` (SQLite):

```bash
vendor/bin/dr install "$PWD/recipes/varbase_starter"
```

## After install

Persistent Login (from Varbase Users Base) needs a session cookie lifetime of 0, or the status
report shows a *Session cookie lifetime* error. A recipe cannot set this. Copy
`web/sites/default/default.services.yml` to `web/sites/default/services.yml` if it does not exist,
and set:

```yaml
parameters:
  session.storage.options:
    cookie_lifetime: 0
```

Keep the other `session.storage.options` keys: this parameter replaces core's whole set. Then
rebuild the cache with `vendor/bin/dr cache:rebuild`.

## Brand kit

Content editors and content admins can restyle the whole site from Canvas > Brand kit.
The palette is the Bootstrap 5.3 colour set under Bootstrap's own names: the eight theme
colours (`--bs-primary` to `--bs-dark`) and the root colours (`--bs-body-color`,
`--bs-body-bg`, `--bs-link-color`, `--bs-border-color` and the rest), plus Bootstrap's named
colours (`--bs-blue` to `--bs-gray-dark`). It ships with the
theme's values, so a fresh site looks unchanged. Canvas global CSS derives the tints, focus
ring, buttons and colour utilities from these colours. The recipe sets the global CSS on
install; add your own global CSS after it.

## Usage

Install via Drupal Recipe Installer Kit. After installation, you'll be redirected to `/admin/dashboard/welcome`.

## Telemetry

Drupal CMS telemetry is off in this project's CI (`DRUPAL_CMS_TELEMETRY=0`). To keep it off on your own install, set `DRUPAL_CMS_TELEMETRY=0` in the environment before installing the site template.

## Learn More

- [Issue #3567072](https://www.drupal.org/project/varbase_starter/issues/3567072)
- [Drupal Recipes](https://www.drupal.org/docs/extending-drupal/drupal-recipes)
