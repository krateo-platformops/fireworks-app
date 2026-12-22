# fireworks-app

A web page with the Krateo PlatformOps logo and fireworks in the color you choose. It is the app the [Krateo quickstart](https://krateo-platformops.github.io/krateo-docs/next/get-started/quickstart) delivers.

The chart serves one static page with an unprivileged nginx. The page, the logo and the chosen color live in a ConfigMap, so there is no image to build.

## Values

| Value | Default | What it does |
|---|---|---|
| `color` | `rainbow` | Required. Color of the fireworks: any CSS color, such as `gold`, `#00c2ff` or `rgb(255 80 120)`, or `rainbow` for a different color in every burst |
| `service.type` | `NodePort` | `NodePort` exposes the page on every node at `service.nodePort`. `ClusterIP` keeps it inside the cluster |
| `service.nodePort` | `31080` | The node port when `service.type` is `NodePort` |
| `image.repository` | `nginxinc/nginx-unprivileged` | The web server image |
| `image.tag` | `1.30.6-alpine` | Its tag |

## Use it with Krateo

Register the chart with a CompositionDefinition:

```yaml
apiVersion: core.krateo.io/v1alpha1
kind: CompositionDefinition
metadata:
  name: fireworks-app
  namespace: fireworks
spec:
  chart:
    url: oci://ghcr.io/krateo-platformops/charts/fireworks-app
    version: "1.1.0"
```

When it reports `Ready`, Krateo serves the `FireworksApp` kind at `composition.krateo.io/v1-1-0`. Each FireworksApp installs the chart, with its `spec` as values, and names its objects after the FireworksApp:

```yaml
apiVersion: composition.krateo.io/v1-1-0
kind: FireworksApp
metadata:
  name: my-fireworks
  namespace: fireworks
spec:
  color: "#00c2ff"
```

## Use it with Helm

```sh
helm install my-fireworks oci://ghcr.io/krateo-platformops/charts/fireworks-app \
  --version 1.1.0 --namespace fireworks --create-namespace --set color=gold
```

## Release

Push a tag such as `1.0.1`. The `release-oci` workflow replaces `CHART_VERSION` in [chart/Chart.yaml](chart/Chart.yaml) and [compositiondefinition.yaml](compositiondefinition.yaml) with the tag, and publishes the chart to `oci://ghcr.io/krateo-platformops/charts/fireworks-app`. A published version can't be changed: fix forward with a new tag.
