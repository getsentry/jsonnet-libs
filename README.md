# jsonnet-libs


# Development

## Setup

Install [mise](https://mise.jdx.dev/), then run:

```
mise run setup
```

`mise.toml` pins uv, and uv installs Python and the dependencies in `uv.lock`.
The setup task also installs the Git hooks.

## Testing

```
mise run test
mise run lint
```
