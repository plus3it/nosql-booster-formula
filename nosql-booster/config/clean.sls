# -*- coding: utf-8 -*-
# vim: ft=sls

include:
{%- if grains.kernel == "Linux" %}
  - nosql-booster.config.lin_clean
{%- elif grains.kernel == "Windows" %}
  - nosql-booster.config.win_clean
{%- endif %}

Avoid being a null-router (config/clean) - NoSQL Booster:
  test.nop: []
