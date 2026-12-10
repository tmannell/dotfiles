# Drupal site profile
For Drupal site projects: custom modules and themes, with contrib and core
installed through Composer.

## Local environment
- Local development runs in DDEV: prefix commands with `ddev`
  (`ddev drush`, `ddev composer`, `ddev exec`).
- Configuration lives in `config/sync`. After any admin/config change,
  run `ddev drush cex -y` and include the config in the change.
- Clear caches (`ddev drush cr`) after adding or changing .yml files,
  templates, or components.
- Never edit contrib or core code; extend or override in custom code, or
  apply a patch through `composer.json` (composer-patches).

## Checks
- PHP: `ddev exec vendor/bin/phpcs --standard=Drupal,DrupalPractice --extensions=php,inc,module,install,theme,profile,test,info,yml,txt,md <files>`
- PHP: `ddev exec vendor/bin/phpstan analyse <files>` (phpstan-drupal, with
  deprecation rules)
- CSS: `ddev exec npx stylelint <files>`
- JS: `ddev exec npx eslint <files>`

## Testing
- Custom modules: PHPUnit. Pick the lightest test type that works: unit
  if no Drupal services are needed, kernel for services/entities/config,
  functional only for pages and forms.
- Run: `ddev exec vendor/bin/phpunit -c web/core <path>`; for the whole
  suite, the path is `web/modules/custom`.
- Coverage: needs Xdebug on (`ddev xdebug status`); if it was off, turn it
  on for the run and off again after.
  `ddev exec XDEBUG_MODE=coverage vendor/bin/phpunit -c web/core --coverage-text --coverage-filter <module dir> <module dir>`
- Themes: no automated tests; checks plus manual check steps in the handoff.
- Browser/E2E tests only for headless or decoupled front ends.

## Conventions
Follow Drupal's conventions for the project's core version (check
`composer.lock`); where the codebase already does something one way,
match it rather than switching to a newer style.

### Front end
- Templates: `extends` when adding to core markup; full copy only when
  changing structure. Add classes via `attributes.addClass()` on the
  outer element.
- Reusable UI pieces become SDC components.
- Keep themes generic: site-specific content belongs in theme settings or
  config, not hard-coded in the theme.
- Logic beyond simple preprocessing belongs in a custom module, where it
  can be tested.
- Twig autoescapes output; don't use `|raw` on anything a user can change.

### Back end
- Use dependency injection in classes; `\Drupal::` only in procedural code
  (hooks, .module and .theme files).
- Build output as render arrays; never put user input in `#markup`
  without escaping (use `#plain_text` or a template).
- Add cache metadata (`#cache` tags, contexts, max-age) to render arrays
  that vary by user, route or content.
- Every route has an access requirement; entity queries set
  `accessCheck()` explicitly.
- Use the Entity and Database APIs with placeholders; never build SQL from
  strings.
- Schema and data changes go in update hooks (`hook_update_N`,
  `hook_post_update_NAME`).
- Translate user-facing strings: `$this->t()` in classes, `t()` elsewhere,
  `|t` in Twig.
