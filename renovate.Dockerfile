#-------------------------
# renovate rebuild trigger
# https://www.php.net/supported-versions.php
#-------------------------

# makes lint happy
FROM scratch

# EOL: 2026-12
# renovate: datasource=docker depName=php versioning=docker
ENV PHP_VERSION=8.2.36

# EOL: 2027-12
# renovate: datasource=docker depName=php versioning=docker
ENV PHP_VERSION=8.3.37

# EOL: 2028-12
# renovate: datasource=docker depName=php versioning=docker
ENV PHP_VERSION=8.4.28

# EOL: 2029-12
# renovate: datasource=docker depName=php versioning=docker
ENV PHP_VERSION=8.5.13

# EOL: 2030-12
# renovate: datasource=docker depName=php versioning=docker
ENV PHP_VERSION=8.6.0
