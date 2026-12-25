# Den reference map

These notes summarize official Den documentation. Use the project-pinned upstream revision for exact syntax and behavior. Do not combine examples from different revisions without checking the APIs at the pin.

## Entities and schema

Read [Declare Hosts & Users](https://den.denful.dev/guides/declare-hosts/) and the [Schema reference](https://den.denful.dev/reference/schema/) when defining entities or shared entity metadata. The guide declares hosts under `den.hosts.<system>.<host>`, host users under that host's `users`, and standalone homes under `den.homes.<system>.<home>`. Consult `den.schema.host`, `den.schema.user`, or `den.schema.home` for shared entity configuration. Distinguish an entity declaration from the aspect that supplies feature configuration.

## Aspects and class modules

Read [Configure Aspects](https://den.denful.dev/guides/configure-aspects/) before adding or wiring an aspect. Owned configurations such as `nixos` or `homeManager` are regular Nix modules. `includes` takes aspect references, and declaring an aspect does not apply it. Trace inclusion from the target's aspect, the relevant schema, or an activated policy. For a function that requests entity context, consult [Parametric Aspects](https://den.denful.dev/explanation/parametric/) before choosing its arguments.

## Policies

Read [Policies](https://den.denful.dev/explanation/policies/) and the [Policies reference](https://den.denful.dev/reference/policies/) when altering context, resolving entities, or routing configuration. A policy takes context and returns a list of effects. Registering it under `den.policies` does not activate it; check the applicable `includes` and required arguments. `policy.include` traverses the aspect tree; `policy.provide` delivers a module directly to a class. Consult the reference for the exact effect signature.

## Attributes, quirks, and pipes

Read [Attributes and pipes](https://den.denful.dev/explanation/quirks-and-pipes/) and [Using attributes and pipes](https://den.denful.dev/guides/attributes/) before changing shared data flow. The current explanation calls the registry `den.attributes` and documents `den.quirks` as another name; older documentation uses [Quirks & Pipes](https://den.denful.dev/guides/quirks/). Check which naming the pinned revision documents. A producer sets a registered attribute key on an aspect; a consumer can receive the collected values through a named class-module argument. Same-scope aggregation needs no pipe policy. For cross-scope flow, consult the documented routing stages instead of assuming parent and child share a pool. Do not give an attribute the same name as a class.

## Home Manager

Read [Homes Integration](https://den.denful.dev/guides/home-manager/) before adding Home Manager content. For a host-managed user, check the Home Manager input or explicit host module, the supported host class, the user's `homeManager` class, and `home.stateVersion`. Write Home Manager options under the `homeManager` key of the appropriate aspect. For a home built independently of the OS, consult [Standalone Home Manager](https://den.denful.dev/guides/standalone-home-manager/) and distinguish its `homeConfigurations` output from a host-managed user. Keep existing state versions when adapting examples.

## Verification

Read [Debug Configurations](https://den.denful.dev/guides/debug/) for REPL inspection and [CI Tests](https://den.denful.dev/tutorials/ci/) for upstream examples. Start with the project's evaluated output. If the Den attrset is temporarily exposed through `flake.den` for inspection, remove that output after debugging, as the guide specifies. Do not use the internal aspect resolver in production configuration.
