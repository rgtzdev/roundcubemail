# rgtz.dev mail: the official Roundcube image plus our skin and config.
# Build from the repo root:  docker build -f rgtz/Dockerfile -t rgtz/mail-webmail:<tag> .
ARG ROUNDCUBE_TAG=1.7.3-apache
FROM roundcube/roundcubemail:${ROUNDCUBE_TAG}

COPY skins/rgtz /usr/src/roundcubemail/skins/rgtz
COPY rgtz/config/rgtz.inc.php /var/roundcube/config/rgtz.inc.php

# The compiled CSS references ../fonts and ../images relative to our skin, so
# borrow Elastic's. -n keeps our own logo/favicon where names collide.
RUN cd /usr/src/roundcubemail/skins \
 && cp -rn elastic/fonts rgtz/fonts \
 && cp -n elastic/images/* rgtz/images/
