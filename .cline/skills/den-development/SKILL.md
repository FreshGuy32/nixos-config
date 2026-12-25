---
name: den-development
description: use when writing or reviewing denful den configurations, including declaring hosts or users, composing den aspects, activating policies, routing attributes or quirks through pipes, and integrating home manager.
---

# Den development

1. Identify the target host, user, or standalone home and the feature being changed. Inspect the existing declarations, aspect includes, and flake inputs. In a flake-based project, locate the Den input's locked revision in `flake.lock`. Use the upstream docs and examples at that revision when available; a local Den checkout or submodule is a matching source only if its revision agrees with the lock. The linked website is a navigation aid, not proof an API exists at the pin. If a relevant API cannot be verified for the pin, report that gap rather than inventing syntax or switching APIs.
2. Read only the relevant section of [the Den reference map](references/den.md). Choose the documented mechanism: entity declarations and schema for entity data, aspects for feature configuration, policies for resolution and routing, attributes and pipes for collected data, or the documented Home Manager integration for home modules.
3. Trace how the proposed configuration reaches its destination. For an aspect, identify its owned class and the `includes` path that makes it reachable. For a policy, identify its activation site, required context, and returned effects. For attributes or legacy quirks, identify producers, the consumer, and whether the data crosses scopes. Preserve existing state versions when adapting upstream examples.
4. Use the documented [Debug Configurations](https://den.denful.dev/guides/debug/) workflow to inspect the affected output, starting with `nix repl`, `:lf .`, and the specific option under `nixosConfigurations.<host>.config` for a NixOS host. Substitute names from the project. Do not report that evaluation succeeded unless it was run successfully. Keep inspection separate from activation; do not deploy as part of a review.
5. Return the affected entity and class, the proposed or applied change and its inclusion or routing path, and the evaluation result or the exact check still needed. Link the relevant upstream documentation.

## Worked check

For the documented `igloo` example, inspect `nixosConfigurations.igloo.config.networking.hostName` after loading the flake with `:lf .`. The guide shows `"igloo"` for that example. For another flake, inspect its actual value rather than assuming the host key is the configured hostname.
