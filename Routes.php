<?php
use CodeIgniter\Router\RouteCollection;
/** @var RouteCollection $routes */
$routes->get('/', 'Transit::home');
foreach (['login','register','profile','admin','history','check'] as $p) $routes->get($p,'Transit::'.$p);
foreach (['login','register','profile','logout','book','pay','cancel','manage','verify'] as $p) $routes->post($p,'Transit::'.$p,['filter'=>'csrf']);
$routes->get('seats/(:num)','Transit::seats/$1');
$routes->get('ticket/(:num)','Transit::ticket/$1');
$routes->get('proof/(:num)','Transit::proof/$1');
