# Prometheus Monitoring Mixin for CoreDNS
[![CircleCI](https://circleci.com/gh/povilasv/coredns-mixin/tree/master.svg?style=shield)](https://circleci.com/gh/povilasv/coredns-mixin)

A set of Grafana dashboards & Prometheus alerts for CoreDNS.

## How to use

This mixin is designed to be vendored into the repo with your infrastructure config.
To do this, use [jsonnet-bundler](https://github.com/jsonnet-bundler/jsonnet-bundler):

## CoreDNS versions

CoreDNS 1.11 moved the *forward* plugin's request and health-check metrics to
shared `coredns_proxy_*` names, told apart by a `proxy_name` label. The mixin
queries these names by default:

| CoreDNS < 1.11 | CoreDNS 1.11+ |
| --- | --- |
| `coredns_forward_request_duration_seconds` | `coredns_proxy_request_duration_seconds{proxy_name="forward"}` |
| `coredns_forward_responses_total` | `coredns_proxy_request_duration_seconds_count{proxy_name="forward"}` |
| `coredns_forward_requests_total` | `coredns_proxy_request_duration_seconds_count{proxy_name="forward"}` |
| `coredns_forward_healthcheck_failures_total` | `coredns_proxy_healthcheck_failures_total{proxy_name="forward"}` |

`coredns_forward_healthcheck_broken_total` kept its name.

For CoreDNS older than 1.11, set `corednsLegacyForwardMetrics` to restore the
old names:

```jsonnet
(import 'coredns-mixin/mixin.libsonnet') + {
  _config+:: {
    corednsLegacyForwardMetrics: true,
  },
}
```

`corednsForwardProxyName` (default `'forward'`) sets the `proxy_name` value
the alerts and dashboard filter on.

## Generate config files

You can manually generate the alerts, dashboards and rules files, but first you
must install some tools:

```
$ go get github.com/jsonnet-bundler/jsonnet-bundler/cmd/jb
$ brew install jsonnet
```

Then, grab the mixin and its dependencies:

```
$ git clone https://github.com/povilasv/coredns-mixin
$ cd coredns-mixin
$ jb install
```

Finally, build the mixin:

```
$ make prometheus_alerts.yaml
$ make dashboards_out
```

The `prometheus_alerts.yaml` file then need to passed
to your Prometheus server, and the files in `dashboards_out` need to be imported
into you Grafana server.  The exact details will depending on how you deploy your
monitoring stack.

## Background

* For more information about monitoring mixins, see this [design doc](https://docs.google.com/document/d/1A9xvzwqnFVSOZ5fD3blKODXfsat5fg6ZhnKu9LK3lB4/edit#).
* CoreDNS Prometheus metrics plugin [docs](https://github.com/coredns/coredns/tree/master/plugin/metrics)
