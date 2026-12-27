# Changelog

All notable changes to the Varbase Starter recipe are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.17] - 2026-12-28
### Fixed
- A visit during the installation no longer leaves the new site on an HTTP 500 until the caches are rebuilt:
  Varbase Recipes 1.0.4 clears the caches at the end
  ([#3622124](https://git.drupalcode.org/project/varbase_starter/-/work_items/3622124), [#3638954](https://git.drupalcode.org/project/varbase_recipes/-/work_items/3638954)).
- A new site on Drupal CMS no longer shows errors in the status report: supported ImageMagick, Sophron and
  CKEditor Media Resize releases, and the session cookie lifetime that Persistent Login needs
  ([#3636078](https://git.drupalcode.org/project/varbase_performance_base/-/work_items/3636078), [#3634041](https://git.drupalcode.org/project/varbase_admin_base/-/work_items/3634041)).
- Images show on a server without ImageMagick ([#3636075](https://git.drupalcode.org/project/varbase_performance_base/-/work_items/3636075)).
- The reason of a form error shows under the field again ([#3649819](https://www.drupal.org/i/3649819)).
### Changed
- Remove the manual session cookie step from the README ([#3639432](https://git.drupalcode.org/project/varbase_starter/-/work_items/3639432)).
- Require Varbase Admin Base 1.0.10, Varbase Performance Base 1.0.3 and Vartheme BS5 5.0.18.

## [1.0.16] - 2026-12-13
### Fixed
- Install fails with Editoria11y 3 (`drupal_cms_accessibility_tools` 2.3.0): drop the Canvas
  components for Editoria11y 2's dashboard views, make their config actions optional, hide
  Editoria11y 3's dashboard blocks from the Canvas library the same way, and lift the `~2.2.0`
  hold on `drupal/drupal_cms_accessibility_tools` back to `^2`
  ([#3639427](https://git.drupalcode.org/project/varbase_starter/-/work_items/3639427)).

### Documentation
- Document installing on Drupal CMS and the Persistent Login session setting ([#3639428](https://git.drupalcode.org/project/varbase_starter/-/work_items/3639428)).

## [1.0.15] - 2026-12-13
### Changed
- Require Varbase Theme - Bootstrap 5 5.0.17 or later, which loads jQuery before the Better Exposed Filters auto-submit script on Drupal 11.5 ([#3646025](https://www.drupal.org/i/3646025)).

### Fixed
- Install fails with Editoria11y 3.x: hold drupal_cms_accessibility_tools at ~2.2.0 until the Canvas components move to the new views ([#3639424](https://git.drupalcode.org/project/varbase_starter/-/work_items/3639424)).
- CI: drupal/cms 2.3.0 unpacks the recipe under test, so the install job fails ([#3639426](https://git.drupalcode.org/project/varbase_starter/-/work_items/3639426)).

## [1.0.14] - 2026-11-27
### Fixed
- Install fails on Drupal 11.5: the Navigation Shortcuts Canvas component needs the removed navigation_shortcuts block ([#3639422](https://git.drupalcode.org/project/varbase_starter/-/work_items/3639422)).

## [1.0.13] - 2026-11-25
### Changed
- Use caret constraints with ^11.4 || ^12.0 to allow Drupal 11.5 and Drupal 12 in Varbase Starter
  ([#3639420](https://git.drupalcode.org/project/varbase_starter/-/work_items/3639420)).

## [1.0.12] - 2026-11-24
### Added
- A Canvas brand kit that restyles the whole site: the Bootstrap 5.3 colours ship as brand kit
  colours under their own `--bs-*` names, Canvas global CSS derives the tints, buttons and
  utilities from them, and content editors and admins can change them
  ([#3638669](https://www.drupal.org/i/3638669)).
### Fixed
- Ship a published Privacy policy page at `/privacy-policy`, with a draft-for-demo warning that
  tells editors to replace it with the site's own privacy statement before launch, so the footer
  and contact form consent links no longer land on an unpublished page
  ([#3639415](https://www.drupal.org/i/3639415)).
- Fresh installs no longer report 12 invalid items under Canvas data health. Each component in the
  shipped patterns has a label (Canvas 1.13 rejects `label: null`), and the recipe no longer ships
  the Navbar Component config, which Canvas disables (the Vartheme BS5 Navbar has an empty value
  in its Placement options) and so could never bring up to date ([#3639417](https://git.drupalcode.org/project/varbase_starter/-/work_items/3639417)).
- Point the "Get Professional Support" links at a Vardot page that exists
  ([#3639402](https://git.drupalcode.org/project/varbase_starter/-/work_items/3639402)).
### Changed
- Change the default PHP version to PHP 8.5 in CI and DDEV
  ([#3638953](https://git.drupalcode.org/project/varbase_starter/-/work_items/3638953)).
- Update vardot/varbase-e2e to 2.0.8 ([#3639416](https://git.drupalcode.org/project/varbase_starter/-/work_items/3639416)).
- Fall back to the Echo test provider in CI when amazee.ai is unavailable
  ([#3639418](https://git.drupalcode.org/project/varbase_starter/-/work_items/3639418)).
- Set the recipe version to `1.0.12`
  ([#3639419](https://git.drupalcode.org/project/varbase_starter/-/work_items/3639419)).

## [1.0.11] - 2026-11-14
### Fixed
- Installing in a language other than English no longer stops with "is not a version that exists
  on component config entity": the recipe keeps the English version of each block component it
  pins, beside the one Canvas made in the install language
  ([#3638218](https://www.drupal.org/i/3638218)).
### Changed
- Set the recipe version to `1.0.11`
  ([#3638237](https://www.drupal.org/i/3638237)).

## [1.0.10] - 2026-11-12
### Fixed
- Store the starter pages' path aliases without a fixed language, so the home page and the other
  starter pages are found when the default language is not English
  ([#3636515](https://www.drupal.org/i/3636515)).
- Confirm the contact form inline instead of showing an error inside its Canvas page, and add the
  missing Terms and Conditions page ([#3636515](https://www.drupal.org/i/3636515)).
### Changed
- Use the Vartheme BS5 PNG email logo (`logo-email.png`) in HTML emails instead of the SVG site
  logo, which many email clients do not show
  ([#3637289](https://www.drupal.org/i/3637289)).
- Update Node.js to >= 24.0 and Yarn to 4.18.1 ([#3635669](https://www.drupal.org/i/3635669)).
- Set the recipe version to `1.0.10`
  ([#3637851](https://www.drupal.org/i/3637851)).

## [1.0.9] - 2026-11-01
### Changed
- Turn off Drupal CMS telemetry in CI (`DRUPAL_CMS_TELEMETRY=0`) and document how to opt out in
  `README.md` ([#3633828](https://www.drupal.org/i/3633828)).
- Set the recipe version to `1.0.9`
  ([#3634623](https://www.drupal.org/i/3634623)).

## [1.0.8] - 2026-10-27
### Fixed
- Stop switching off the search page display that Drupal CMS Search 2.2.7 removed, and require
  `drupal/drupal_cms_search` `^2.2.7`. Fresh installs crashed on `views.view.search` without it
  ([#3633434](https://www.drupal.org/i/3633434)).
### Changed
- Set the recipe version to `1.0.8`
  ([#3633543](https://www.drupal.org/i/3633543)).

## [1.0.7] - 2026-10-19
### Added
- A Copy link item in the Social media menu, shipped disabled because the design does not show it
  in the footer. Enable it to copy the page address, through the HTMX handler in Vartheme BS5
  ([#3631091](https://www.drupal.org/i/3631091))
  ([#3631092](https://www.drupal.org/i/3631092)).
- Search built on the Varbase Search Base recipe: a Canvas `/search` page with blog result cards,
  a Tags facet, the Content Type facet and the Date Published group
  ([#3631161](https://www.drupal.org/i/3631161)).
### Changed
- Set the recipe version to `1.0.7`.
- Require every Varbase base recipe at its stable release (`~1.0.0`) and
  `drupal/vartheme_bs5` at `~5.0.0`, instead of dev branches.
- Update the version badge to `1.0.7` in `README.md`.

## [1.0.6] - 2026-10-11
### Changed
- Set the recipe version to `1.0.6`.
- Require every Varbase base recipe at its stable release (`~1.0.0`) and
  `drupal/vartheme_bs5` at `~5.0.0`, instead of dev branches.
- Update the version badge to `1.0.6` in `README.md`.
- Remove the temporary CI-only `twig/twig:<3.30` pin and `enshrined/svg-sanitize`
  alias. Drupal core fixed the Twig 3.30 error, and `drupal/svg_image` 3.2.5
  allows svg-sanitize 1.0, so installs no longer need the alias
  ([#3629798](https://www.drupal.org/i/3629798)).

## [1.0.5] - 2026-10-09
### Changed
- Set the recipe version to `1.0.5`.
- Require every Varbase base recipe at its stable release (`~1.0.0`) and
  `drupal/vartheme_bs5` at `~5.0.0`, instead of dev branches.
- Update the version badge to `1.0.5` in `README.md`.
### Fixed
- Stop requiring the `drupal_cms_admin_ui`, `drupal_cms_media` and
  `drupal_cms_privacy_basic` recipes, which Drupal CMS 2.2.3 removed, so Varbase
  Starter installs on Drupal CMS 2.2.3, and cover the Varbase dashboard in the
  functional testing suite ([#3629385](https://www.drupal.org/i/3629385)).

## [1.0.4] - 2026-09-27
### Changed
- Update `@vardot/varbase-e2e` to 2.0.6 for the deadline-budgeted Canvas editor
  step and the smartSettle timeout fixes
  ([#3625367](https://www.drupal.org/i/3625367)).
- Update `@vardot/varbase-e2e` to 2.0.7 and add accessibility structure coverage,
  and keep the functional testing suite green by building CI on Twig 3.29 until a
  Twig release compatible with Drupal core is out
  ([#3625607](https://www.drupal.org/i/3625607)).
- Set the recipe version to `1.0.4`.
- Require every Varbase base recipe at its stable release (`~1.0.0`) and
  `drupal/vartheme_bs5` at `~5.0.0`, instead of dev branches.
- Update the version badge to `1.0.4` in `README.md`.

## [1.0.3] - 2026-09-23
### Added
- Add the breadcrumb block to the About Varbase and Features banners.
### Changed
- Set the recipe version to `1.0.3`.
- Require every Varbase base recipe at its stable release (`~1.0.0`) and
  `drupal/vartheme_bs5` at `~5.0.0`, instead of dev branches.
- Update the version badge to `1.0.3` in `README.md`.
### Fixed
- Set the Blog banner heading to level 1, so the Blog page has an h1.

## [1.0.2] - 2026-09-10
### Changed
- Set the recipe version to `1.0.2`.
- Require every Varbase base recipe at its stable release (`~1.0.0`) and
  `drupal/vartheme_bs5` at `~5.0.0`, instead of dev branches.
- Update the version badge to `1.0.2` in `README.md`.
- Test the pipeline only with Drupal CMS, and rename the test jobs to
  `functional`.
- Rename the CI install job to `Drupal CMS - Varbase Starter`, and install the
  site template from the recipe with a guard that fails the job when demo
  content is missing.
### Fixed
- Remove the 21 broken `canvas.component.sdc.vartheme_bs5.*` fallback config
  files and their `disable: []` actions. The install goes from 567 warnings to
  0.
- Install `canvas_page_template_component` from the recipe, so Canvas does not
  install it during `RecipeAppliedEvent` and rebuild the container
  mid-dispatch. `drush site:install` no longer fails with
  `You have requested a synthetic service ("kernel")` on plain Drupal CMS.

## [1.0.1] - 2026-09-08
### Changed
- Set the recipe version to `1.0.1`.
- Remove the four never-applied base recipes (`varbase_i18n_base`,
  `varbase_ai_base`, `varbase_api_base` and `varbase_auth_base`), so the
  template resolves on Stable for Drupal CMS.
- Update `@vardot/varbase-e2e` to `^2.0.4`.
- Require every Varbase base recipe at its stable release (`~1.0.0`) instead of
  `1.0.x-dev`: `varbase_admin_base`, `varbase_users_base`,
  `varbase_security_base`, `varbase_performance_base`, `varbase_media_base`,
  `varbase_editor_base`, `varbase_content_base`, `varbase_canvas_base`,
  `varbase_workflow_base`, `varbase_seo_base`, `varbase_webform_base`,
  `varbase_page_base`, `varbase_blog_base` and `varbase_demo_content`. A stable
  release must not ship dev constraints.
- Require `drupal/vartheme_bs5` at `~5.0.0` instead of `5.0.x-dev`.
- Update the version badge to `1.0.1` in `README.md`.
### Fixed
- Temporarily remove the Entity Clone functional testing coverage, which fails
  now the module is not installed.

## [1.0.0] - 2026-09-06
### Changed
- Set the recipe version to `1.0.0` for the first stable release.
- Require every Varbase base recipe at its stable release (`~1.0.0`) instead of
  `1.0.x-dev`: `varbase_admin_base`, `varbase_users_base`,
  `varbase_security_base`, `varbase_performance_base`, `varbase_media_base`,
  `varbase_editor_base`, `varbase_content_base`, `varbase_canvas_base`,
  `varbase_workflow_base`, `varbase_i18n_base`, `varbase_seo_base`,
  `varbase_ai_base`, `varbase_api_base`, `varbase_webform_base`,
  `varbase_auth_base`, `varbase_page_base`, `varbase_blog_base` and
  `varbase_demo_content`. A stable release must not ship dev constraints.
- Require `drupal/vartheme_bs5` at `~5.0.0` instead of `5.0.x-dev`.
- Update the version badge to `1.0.0` in `README.md`.

## [1.0.0-rc4] - 2026-09-03
### Changed
- Stop declaring `drupal/canvas_icon_picker` here: the Canvas Icon Picker now
  comes with `vartheme_bs5`, so the recipe no longer requires or installs it.
- Drop the `scripts/drupal-libraries-sync.js` script and assert the front-end
  library files in CI instead, now that the libraries come from Composer.
- Drop the temporary CI pins that forced `varbase_admin_base`,
  `varbase_content_base`, `varbase_editor_base`, `varbase_media_base`,
  `varbase_api_base` and `ace_editor` to their dev branches. All six are
  released and satisfied by the constraints in `composer.json`, so the pipeline
  now tests the released packages the recipe actually resolves to.
- Update the version badge to `1.0.0-rc4` in `README.md`.
### Fixed
- Pin the header and footer page-region block components to the `active`
  component version, so a block config change no longer invalidates the region.

## [1.0.0-rc3] - 2026-09-01
### Added
- Add the Canvas Icon Picker (`drupal/canvas_icon_picker`) to the recipe.
- Add functional testing coverage for Drupal Canvas page translations.
### Changed
- Apply the new `varbase_canvas_base` recipe, which now owns the `canvas_override`
  install and the Drupal Canvas page, component library, pattern, template and
  global region permissions that `varbase_content_base` used to grant.
- Stop shipping `vardot/varbase-patches` and the Drupal CMS wiring script in the
  recipe, and wire them inline in CI instead.
- Update the version badge to `1.0.0-rc3` in `README.md`.
### Fixed
- Re-export the Vartheme BS5 icon component config for the whole Bootstrap Icons
  pack, so editing a component no longer 500s when an icon prop drops its enum.

## [1.0.0-rc2] - 2026-08-17
Supersedes 1.0.0-rc1. The Composer artifact published for 1.0.0-rc1 was built from a
commit that predates the search index configuration and the Canvas component version
re-mint, so `composer require drupal/varbase_starter` installed a tree without them.
Use 1.0.0-rc2 instead.
### Changed
- Add the search index view modes and displays for the content types and taxonomy terms.
- Give the search results page a heading and one readable result per row.
- Update the version badge to `1.0.0-rc2` in `README.md`.
### Fixed
- Re-mint the stale Canvas component version pins.
- Create the header search block after the search view display that provides it, so the install no longer warns that the `views_exposed_filter_block:search-block_1` block plugin was not found and the header region no longer pins a stale Canvas component version.

## [1.0.0-rc1] - 2026-08-15
### Added
- Add the header search box to the Varbase Starter header region.
- Add Varbase Patches to the composer requirements and a Drupal CMS wiring script.
- Add Varbase E2E Automated Functional Testing and fast CI.
### Changed
- Pin the bundled Varbase base recipes (`varbase_*_base`, `varbase_demo_content`, `varbase_ai_base`) to `~1.0.0`, `drupal/vartheme_bs5` to `~5.0.0`, and `vardot/varbase-patches` to `~11.0.0`.
- Update the version badge to `1.0.0-rc1` in `README.md`.
### Fixed
- Remove the leading slash from the site template finish_url.

## [1.0.0-beta1] - 2026-07-10
### Added
- Add reusable Canvas Patterns (sections) to Varbase Starter.
### Changed
- Update Drupal Core from ~11.3.0 to ~11.4.0 in the Varbase Starter recipe.
- Pin the bundled Varbase base recipes (`varbase_*_base`, `varbase_demo_content`, `varbase_ai_base`) to `~1.0.0` and `drupal/vartheme_bs5` to `~5.0.0`.
- Update the version badge to `1.0.0-beta1` in `README.md`.
- Run CI on tag pushes and add the README pipeline and release badges.
### Fixed
- Fix stale active_version and missing alignment prop field definition for the Card Logo component.

## [1.0.0-alpha2] - 2026-06-21
### Changed
- Maintenance and dependency updates for the Varbase Starter recipe.

## [1.0.0-alpha1]
### Added
- Initial release of the Varbase Starter recipe.

[Unreleased]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.17...1.0.x
[1.0.17]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.16...1.0.17
[1.0.16]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.15...1.0.16
[1.0.15]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.14...1.0.15
[1.0.14]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.13...1.0.14
[1.0.13]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.12...1.0.13
[1.0.12]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.11...1.0.12
[1.0.11]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.10...1.0.11
[1.0.10]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.9...1.0.10
[1.0.9]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.8...1.0.9
[1.0.8]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.7...1.0.8
[1.0.7]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.6...1.0.7
[1.0.6]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.5...1.0.6
[1.0.5]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.4...1.0.5
[1.0.4]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.3...1.0.4
[1.0.3]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.2...1.0.3
[1.0.2]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.1...1.0.2
[1.0.1]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.0...1.0.1
[1.0.0]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.0-rc4...1.0.0
[1.0.0-rc4]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.0-rc3...1.0.0-rc4
[1.0.0-rc3]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.0-rc2...1.0.0-rc3
[1.0.0-rc2]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.0-rc1...1.0.0-rc2
[1.0.0-rc1]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.0-beta1...1.0.0-rc1
[1.0.0-beta1]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.0-alpha2...1.0.0-beta1
[1.0.0-alpha2]: https://git.drupalcode.org/project/varbase_starter/-/compare/1.0.0-alpha1...1.0.0-alpha2
[1.0.0-alpha1]: https://git.drupalcode.org/project/varbase_starter/-/tags/1.0.0-alpha1
