<?php
// rgtz.dev mail — loaded by the container entrypoint after its own config.
$config['product_name'] = 'rgtz.dev mail';
$config['skin'] = 'rgtz';
$config['dark_mode_support'] = true;
// Explicit so the login/header logo never falls back to the parent skin's.
$config['skin_logo'] = 'skins/rgtz/images/logo.svg';
// Elastic only. Users shouldn't end up on a skin we didn't brand.
$config['skins_allowed'] = ['rgtz'];
