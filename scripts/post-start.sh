if [ -f "web/sites/default/settings.php" ]; then
  echo "                                       "
  echo "======================================="
  echo "                                       "
  echo "Drupal Quickstart environment is ready!"
  echo "Visit: https://drupal-quickstart.lndo.site"
  echo "                                       "
  echo "======================================="
  echo "                                       "
  echo "To access the Drupal admin interface, use the one-time login URL below:"
  drush uli
else
  composer install
  drush si --db-url=mysql://drupal11:drupal11@database/drupal11 -y --account-name=admin --account-pass=admin --site-name="Drupal 11 Quickstart" --yes
fi