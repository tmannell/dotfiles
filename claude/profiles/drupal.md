# Drupal profile

## Environment
- Local development runs in DDEV: prefix commands with `ddev`
  (`ddev drush`, `ddev composer`, `ddev exec`).
- Configuration lives in `config/sync`. After any admin/config change,
  run `ddev drush cex -y` and include the config in the change.
- Clear caches (`ddev drush cr`) after adding or changing .yml files,
  templates, or components.
- Never edit contrib or core code; extend or override in custom code.

## Checks
- PHP: `ddev exec vendor/bin/phpcs --standard=Drupal,DrupalPractice --extensions=php,inc,module,install,theme,profile,test,info,yml,txt,md <files>`
- CSS: `ddev exec npx stylelint <files>`

## Testing
- Custom modules: PHPUnit. Pick the lightest test type that works: unit
  if no Drupal services are needed, kernel for services/entities/config,
  functional only for pages and forms.
- Coverage (needs Xdebug or PCOV in DDEV; not yet checked on a real project):
  `ddev exec XDEBUG_MODE=coverage vendor/bin/phpunit -c web/core --coverage-text --coverage-filter <module dir> <module dir>`
- Themes: no automated tests; checks plus manual check steps in the handoff.
- Browser/E2E tests only for headless or decoupled front ends.

## Theming
- Templates: `extends` when adding to core markup; full copy only when
  changing structure. Add classes via `attributes.addClass()` on the
  outer element.
- Reusable UI pieces become SDC components.
- Keep themes generic: site-specific content belongs in theme settings or
  config, not hard-coded in the theme.
- Accessibility: keep the skip link, visually-hidden labels, alt text,
  and visible focus styles.
- Project-specific style choices (CSS approach, naming, tokens) live in the
  project CLAUDE.md.
