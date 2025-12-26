#!/bin/bash
set -e

if [ ! -f composer.json ]; then
  echo "Criando projeto Drupal 11"
  composer create-project drupal/recommended-project .
  composer require drush/drush
fi

echo "Ajustando permissões"
chown -R www-data:www-data web/sites
chmod -R 775 web/sites/default/files || true

echo "Apache iniciado"
exec apache2-foreground