cd $FORGE_SITE_PATH
git pull origin $FORGE_SITE_BRANCH

$FORGE_COMPOSER install --no-dev --no-interaction --prefer-dist --optimize-autoloader

# Build the Vite/Inertia assets (client + SSR). public/build is gitignored.
npm ci --no-audit --no-fund
npm run build

touch /tmp/fpmlock 2>/dev/null || true
( flock -w 10 9 || exit 1
    echo 'Reloading PHP FPM...'; sudo -S service $FORGE_PHP_FPM reload ) 9</tmp/fpmlock

$FORGE_PHP artisan migrate --force
$FORGE_PHP artisan optimize
