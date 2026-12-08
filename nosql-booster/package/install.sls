# -*- coding: utf-8 -*-
# vim: ft=sls

include:
{%- if grains.kernel == "Linux" %}
  - nosql-booster.package.lin_install
{%- elif grains.kernel == "Windows" %}
  - nosql-booster.package.win_install
{%- endif %}

Avoid being a null-router (package/install) - NoSQL Booster:
  test.nop: []
