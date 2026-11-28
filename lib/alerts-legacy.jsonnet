// Alerts rendered for CoreDNS older than 1.11; used by tests-legacy.yaml.
std.manifestYamlDoc(((import '../mixin.libsonnet') + {
                       _config+:: { corednsLegacyForwardMetrics: true },
                     }).prometheusAlerts)
