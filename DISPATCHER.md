<!-- BEGIN GENERATED SKILL DISPATCHER -->
| Trigger (what the user said or you're about to do) | Skill to load |
|---|---|
| `charly tui` / agent TUI / interactively browse agent sessions | `/charly-agent:tui` |
| `charly box set` / `charly box add-candy` / `charly box rm-candy` / `charly box write` / `charly box cat` / `charly box fetch` / `charly box refresh` | `/charly-authoring:authoring` |
| `charly agent` / agent control plane / sessions / runs / terminal channels / `charly tui` / MCP routing / agent target routing | `/charly-automation:agent` |
| host command alias / `charly alias` / wrapper script in a container | `/charly-automation:alias` |
| crabbox CLI / local coordinator / remote-execution broker / composing the crabbox candies | `/charly-automation:crabbox-deploy` |
| `charly config` encrypted volumes / gocryptfs / the `--encrypt` flag / config mount-unmount-status-passwd | `/charly-automation:enc` |
| the herdr box (box/herdr) / the check-herdr-pod bed / composing the herdr + socat candies / the herdr: check verb + charly herdr CLI against a deployed herdr venue | `/charly-automation:herdr-box` |
| OpenClaw gateway / the OpenClaw family's candies / model auth / browser integration / channel setup | `/charly-automation:openclaw-deploy` |
| sidecars via `charly config` / Tailscale exit nodes / `env_accept` / `env_require` / pod networking | `/charly-automation:sidecar` |
| `charly tmux` sessions / terminal channels / snapshot / transcript / detached-reattach / gRPC terminal | `/charly-automation:tmux` |
| `charly udev` / GPU device access rules / container GPU troubleshooting | `/charly-automation:udev` |
| `charly bpf` / eBPF readiness / BPF-LSM / kernel BPF config | `/charly-bpf:bpf` |
| `charly box build` / `charly box generate` / Containerfile | `/charly-build:build` |
| `charly docs` / the opencharly.ai site / the opencharly/docs repo / Starlight/Astro / `candy/plugin-docs` (runtime plugin) or `candy/docs-site` | `/charly-build:docs` |
| `charly box build` / `charly box generate` / Containerfile | `/charly-build:generate` |
| `charly box load` / delivering an image into a pod's NESTED podman store / nested-podman-socket / the container twin of `charly vm cp-box` | `/charly-build:load` |
| `charly migrate` / schema migration / legacy config shape / migration table / adding a migration step | `/charly-build:migrate` |
| `charly box reconcile` / cross-repo `@github` pin alignment / candy-version-mismatch cleanup | `/charly-build:reconcile` |
| Secret management / `charly secrets` / Secret Service / GPG `.secrets` | `/charly-build:secrets` |
| `charly box validate` / schema error | `/charly-build:validate` |
| `charly cache` / git-ref cache / stale @github ref resolution / pinned ref won't advance | `/charly-cache:cache` |
| `charly candy` / candy set / candy add-pac/add-deb/add-rpm / edit a candy manifest / candy params / regenerate a plugin's params / cue_types_gen.go / regenerating a candy params package, or a CI drift gate for a generated cue_types_gen.go | `/charly-candy-cli:candy` |
| `charly cardwire` / cardwire GPU manager / GPU block/unblock / cardwired | `/charly-cardwire:cardwire` |
| the `cdp:` check verb / Chrome DevTools Protocol browser automation from a candy/box plan (out-of-process plugin plugin-cdp; connect to port 9222, navigate, click, screenshot, evaluate, OAuth flows inside containers) | `/charly-check:cdp` |
| `charly check *` (ANY check verb, incl. `charly check box`) / `charly check run <bed>` (the disposable-deploy R10 bed) / authoring `disposable: true` check beds / `charly check live` / the probe verbs (cdp/wl/dbus/vnc/mcp/record/spice/libvirt) / `iterate:` AI-agent scoring / `plan:` step authoring / `charlycheck/*` branches / Agent Driven Evaluation (ADE) / `charly box feature run` / `charly check feature run` / `charly feature list/pending/validate` / authoring a candy's `plan:` + `description:` string / the agent grader for `agent-check:` steps / Verify a cutover by running the R10 beds (drive `charly check run <bed>`) / Evaluate/audit a deployment config (image or deploy, yours) | `/charly-check:check` |
| the DISPOSABLE `check-sway-browser-vnc-pod` bed / the live-container R10 gate for the Sway desktop verb surface (cdp / wl / vnc / dbus / mcp / record) on the shipping sway-browser-vnc image — reach for it when running or maintaining that bed, or when a change touches the Sway verb surface | `/charly-check:check-sway-browser-vnc` |
| driving a text console by screenshot + OCR + keyboard / console installer / first-boot provisioning / a shell command over a KVM or VM console / open a terminal on a remote machine / run a command and read its output via OCR / sudo over a console / enter a LUKS passphrase at the initramfs prompt / continuous OCR-until-condition / named outcomes / if-then-else / case-switch / bounded while over a console / the `flow` method / set the UEFI boot order from inside the OS / efibootmgr / boot-order / boot the installer medium once via --bootnext / generic console actions over a VM console (SPICE) / `sdk/kit` ConsoleSession, ConsoleFlow, ConsoleTransport | `/charly-check:console-automation` |
| the `crabbox:` check verb / probing the Crabbox CLI or coordinator from a candy or box plan | `/charly-check:crabbox` |
| the `cua:` check verb / driving a live desktop through Cua Driver from a candy/box plan (out-of-process plugin; status, list-apps, list-windows, get-window-state, screenshot, click, type, key, hotkey, launch-app, recording) / a `kind: cua` entity / Cua Driver connection + permission defaults (permission_mode standard bounded unrestricted, driver path, session env) / the allow_control desktop-safety gate / foreground vs background delivery / a Cua Fleet image / a KubeVirt containerDisk / the `container_disk` VM source (pull a bootable guest disk from OCI and boot it locally) / the layer-cua candies (cua-driver, cua-session, cua-computer-server, cua-guest, cua-hyprland-plugin) | `/charly-check:cua` |
| the `dbus:` check verb / D-Bus interaction inside a container from a candy/box plan (out-of-process plugin plugin-dbus; EXEC-based gdbus over the executor reverse channel — session and system bus, method calls, property get/set, introspection, desktop notifications) | `/charly-check:dbus` |
| the `libvirt:` check verb / libvirt-RPC probing of a VM from a candy/box plan (out-of-process plugin plugin-vm; domain info, framebuffer screenshots, send-key, passwd, QMP, qemu-guest-agent client, snapshots, lifecycle events) | `/charly-check:libvirt` |
| the `openclaw:` check verb / probing an OpenClaw gateway from a candy or box plan | `/charly-check:openclaw-cmd` |
| the `punktfunk:` check verb / probing or managing a punktfunk streaming host from a candy or box plan | `/charly-check:punktfunk` |
| the `record:` check verb / capturing terminal or desktop evidence from a candy/box plan (out-of-process plugin plugin-record; asciinema terminal casts, pixelflux/wf-recorder desktop video, session capture) | `/charly-check:record` |
| the `spice:` check verb / SPICE-wire interaction with a VM from a candy/box plan (out-of-process plugin plugin-spice; handshake, native-SPICE display screenshots, keyboard/mouse input injection) | `/charly-check:spice` |
| the `transcode:` pipeline verb / MJPEG to MP4 capture-evidence transcode / instrument `pipeline:` word | `/charly-check:transcode` |
| the `vnc:` check verb / VNC-RFB desktop automation from a candy/box plan (out-of-process plugin plugin-vnc, pod AND vm targets; connect, authenticate, screenshot, click coordinates, type, RFB protocol interaction) | `/charly-check:vnc` |
| CachyOS tool gate / `box/cachyos-coder-tools` / the CachyOS home of the language-runtimes, pixi, typst and github-actions candies | `/charly-coder:cachyos-coder-tools` |
| `charly config` / set up an image deployment / quadlet generation / secrets provisioning / encrypted volumes / data seeding / volume backing | `/charly-core:charly-config` |
| `charly doctor` / host health / dependency check / hardware or GPU detection diagnosis | `/charly-core:charly-doctor` |
| `charly clean` / build-artifact retention / `keep_images` / `keep_check_runs` / image-tag pruning / `.check` run cleanup / leftover OCI export archives in the builder's state root | `/charly-core:clean` |
| `charly deploy add/del` / pod or container deploys / Disposable-flag semantics / `disposable: true` authorization / preemptible-flag / `requires_exclusive:` / `charly preempt` / exclusive host-resource arbitration (GPU passthrough contention) | `/charly-core:deploy` |
| the local Crabbox coordinator / the `crabbox-coordinator` service on :8080 / `/v1/health` + `/v1/ready` on a fully-local Crabbox broker / deploying or troubleshooting the postgresql-backed Crabbox control plane | `/charly-crabbox:crabbox-coordinator` |
| CachyOS images / `cachyos*` / `charly-cachyos` workstation profile / `box/cachyos` submodule | `/charly-distros:cachyos` |
| CDI / nvidia.com/gpu / `--device nvidia.com/gpu=all` / a GPU image whose driver libraries must come from the host / nvidia-smi reports Driver/library version mismatch / inference runs on CPU on a GPU host / VRAM estimate is empty | `/charly-distros:cdi` |
| editing candy/cdi, the driver-user-space strip, or the injected-driver probe | `/charly-distros:cdi-layer` |
| Fedora images / `fedora*` / `box/fedora` submodule (the base/builder stack, `charly-fedora`) | `/charly-distros:charly-fedora` |
| Debian images / `debian*` / `box/debian` submodule | `/charly-distros:debian` |
| Debian images / `debian*` / `box/debian` submodule | `/charly-distros:debian-builder` |
| Debian images / `debian*` / `box/debian` submodule | `/charly-distros:debian-debootstrap` |
| Fedora images / `fedora*` / `box/fedora` submodule (the base/builder stack, `charly-fedora`) | `/charly-distros:fedora` |
| Fedora images / `fedora*` / `box/fedora` submodule (the base/builder stack, `charly-fedora`) | `/charly-distros:fedora-builder` |
| Fedora images / `fedora*` / `box/fedora` submodule (the base/builder stack, `charly-fedora`) | `/charly-distros:fedora-nonfree` |
| The CI-runner Ubuntu VM / `githubrunner-ubuntu` / the `check-githubrunner-ubuntu-vm` bed / A CI lane failing on a self-hosted Ubuntu runner (docker daemon, disk, buildx builder) | `/charly-distros:githubrunner-ubuntu` |
| nested-podman-socket / serving a rootless podman API socket at uid 1000 inside a pod / the `/run/user/1000` runtime-dir named volume | `/charly-distros:nested-podman-socket` |
| Fedora images / `fedora*` / `box/fedora` submodule (incl. the GPU base `nvidia` / `python-ml`) | `/charly-distros:nvidia` |
| Ubuntu images / `ubuntu*` / `box/ubuntu` submodule | `/charly-distros:ubuntu` |
| Ubuntu images / `ubuntu*` / `box/ubuntu` submodule | `/charly-distros:ubuntu-builder` |
| Ubuntu images / `ubuntu*` / `box/ubuntu` submodule | `/charly-distros:ubuntu-debootstrap` |
| `charly feature` / feature list / feature pending / feature validate / ADE entity descriptions | `/charly-feature:feature` |
| Fireactions / GitHub Actions runners on microVMs / the `fireactions:` host or runner / the pool scheduler / `layer-fireactions` / a runner pool with no spare block device / the containerd snapshotter configuration / devmapper vs blockfile / the `check-fireactions-*` beds | `/charly-fireactions:fireactions` |
| Firecracker / a microVM / `charly firecracker` / the root-drive + kernel artefact / the `firecracker:` verb or command surface / building a microVM box image / an ext4 root drive / booting a guest under KVM without libvirt / the `check-firecracker-*` beds / the Firecracker pool host | `/charly-firecracker:firecracker` |
| Editing a box (`box/<name>/charly.yml` — boxes live in the `box/<distro>` submodules; main owns none), box composition | `/charly-image:image` |
| Editing a candy (`candy/<name>/charly.yml`), candy authoring, candy tasks/services | `/charly-image:layer` |
| `external_builder: mise` / the `mise:` plan-step verb / provisioning the mise dev-tool manager into an image | `/charly-image:mise` |
| Verify a cutover by running the R10 beds (drive `charly check run <bed>`) / Evaluate/audit a deployment config (image or deploy, yours) / Sub-agents / dynamic workflows / agent teams / agent-lifecycle or commit-push gate hooks / Monitor a subagent's progress / stop a stalled, idle, or looping worker / Todo ledger / interruption safety / never drop in-flight work across a new instruction | `/charly-internals:agents` |
| OCI labels / capabilities contract | `/charly-internals:capabilities` |
| Hard-cutover concerns / rename sweeps | `/charly-internals:cutover-policy` |
| Adding or reshaping a field / shape / kind / verb / capability / mechanism — read the governing DESIGN.md row and DESIGN.cue first (R11) / A spike round has named its winning candidate and the first implementation edit has not happened — the R11 plan conformance pass, before any code is written against the winner / Editing `DESIGN.md` / `DESIGN.cue` / `design/` / citing a `D-<AREA>-<n>` requirement / `charly task design-check` / `scripts/design-check.sh` | `/charly-internals:design` |
| Disposable-flag semantics / `disposable: true` authorization / preemptible-flag / `requires_exclusive:` / `charly preempt` / exclusive host-resource arbitration (GPU passthrough contention) | `/charly-internals:disposable` |
| Egress config validation — validating/generating the config files charly WRITES to a system (`candy/plugin-fleet/egress.go`, `ValidateEgress`, the vendored CUE egress schemas in `candy/plugin-egress/egress-schemas/vendor/`, cloud-init/k8s_object/units/ssh_config/libvirt-XML egress) | `/charly-internals:egress` |
| `charly box build` / `charly box generate` / Containerfile | `/charly-internals:generate-source` |
| Git/`gh` workflow — `feat/` branch, commit, PR-only landing (NO direct push to main), branch protection, the `pr-validator` fresh-evaluator gate, native auto-merge + tag-on-merge CalVer-at-merge, worktree, sync-to-upstream, branch/worktree prune, cross-repo R10 landing / Filing an issue (its mandatory `category:` + `type:` labels) / triaging or backfilling issue labels / a close-time or org-wide label audit | `/charly-internals:git-workflow` |
| Go source work (adding/modifying `charly` commands) / Editing `spec/schema/*.cue` / `charly task cue-gen` / `cue exp gengotypes` / generated `cue_types_gen.go` / Schema Driven Design (SDD) / a schema spike | `/charly-internals:go` |
| Go code-quality / AGENTS.md-compliance audit / `golangci-lint` / `dupl` / duplication or dead-code check / `.golangci.yml` | `/charly-internals:go-quality` |
| IR / InstallPlan / EmitTarget / OCITarget | `/charly-internals:install-plan` |
| local-target deploy / `target: local` / `host: local` (default) / SSH-host deploys / `user:` / `ssh_arg:` | `/charly-internals:local-infra` |
| Marketplace / skill-corpus generation — `charly marketplace generate`, the refs list (candy/charly-marketplace/charly.yml), the drift gate, the daily refresh PRs, per-harness vendoring, or 'my skill is stale' | `/charly-internals:marketplace` |
| Authoring a plugin (a candy with a `plugin:` block) / builtin vs out-of-tree plugin / per-plugin `.cue` schema (single source → `gengotypes` for dev + schema-over-`Describe` RPC at runtime) / the plugin SDK (`github.com/opencharly/sdk`, the proxy-resolved contract module — no submodule) / `sdk/**` / a compiled-in plugin candy (`compiled_plugins:`) or host-coupled kit candy / an external plugin module / Editing `spec/schema/*.cue` / `charly task cue-gen` / `cue exp gengotypes` / generated `cue_types_gen.go` / Schema Driven Design (SDD) / a schema spike | `/charly-internals:plugin` |
| Set up a new repository in the opencharly org (required workflows, ruleset, auto-merge, CalVer tags) / How the org ruleset / dotgithub workflows / native auto-merge / tag-on-merge CalVer work / Issue labels for a new repository (the org form, the bootstrap label sync, the four mandatory fields, no repo-specific labels) | `/charly-internals:repo-setup` |
| Skill authoring / skill maintenance / where does this doc content belong | `/charly-internals:skills` |
| Agent Driven Evaluation (ADE) / `charly box feature run` / `charly check feature run` / `charly feature list/pending/validate` / authoring a candy's `plan:` + `description:` string / the agent grader for `agent-check:` steps / Engineering-discipline triggers (failure surfaced / dup pattern / ad-hoc fix tempting / "out of scope" framing) / Go code-quality / AGENTS.md-compliance audit / `golangci-lint` / `dupl` / duplication or dead-code check / `.golangci.yml` | `/charly-internals:strict-policy` |
| `charly update` / `charly vm *` / VM entities in `vm.yml` or `vm:` | `/charly-internals:vm-deploy-target` |
| VmSpec / libvirt / cloud-init / OVMF internals | `/charly-internals:vm-spec` |
| Resolving host storage paths through storeroot, selecting an XDG root, or handling Charly root overrides and search lists | `/charly-internals:xdg` |
| the `kube:` check verb / Kubernetes cluster probing from a candy/box plan (out-of-process plugin; nodes, pods, ingress, wait-ready, storageclass, addons, raw resource GETs — every method observes, none changes state) | `/charly-kubernetes:check-k8s` |
| `step:helm-release` / `verb:helm` / installing a Helm chart from a candy plan / the `helm_charts:` deploy field and its kustomize `helmCharts:` emission / the `--enable-helm` apply path | `/charly-kubernetes:helm` |
| kind (Kubernetes-in-Docker) / kindcluster deploy / local Kubernetes-in-Docker / a kind cluster on podman/docker/containerd / KIND_EXPERIMENTAL_PROVIDER / composing the kind candy | `/charly-kubernetes:kind` |
| the `kubevirt:` check verb / probing a running KubeVirt cluster from a candy/box plan (vm / vmi / wait-ready / guest-info / migration / snapshot / datavolume) | `/charly-kubevirt:check-kubevirt` |
| KubeVirt / `kind: kubevirt` / a `kubevirt:` or `target: kubevirt` deploy / `deploy:kubevirt` / running a charly VM on a Kubernetes cluster / `charly kubevirt` CLI (build/create/start/stop/restart/destroy/console/ssh/snapshot/migrate/gpu/status) / the VirtualMachine CR lifecycle | `/charly-kubevirt:kubevirt` |
| installing KubeVirt + CDI on a cluster / `candy/kubevirt-operator` / the kubevirt platform leg of a check bed | `/charly-kubevirt:kubevirt-operator` |
| CachyOS images / `cachyos*` / `charly-cachyos` workstation profile / `box/cachyos` submodule | `/charly-local:charly-cachyos` |
| local-target deploy / `target: local` / `host: local` (default) / SSH-host deploys / `user:` / `ssh_arg:` / Managed `~/.config/charly/ssh_config` fragment / `charly vm create` writes Host stanza | `/charly-local:local-deploy` |
| Editing `local.yml` / authoring `kind: local` templates | `/charly-local:local-spec` |
| the ClawHub CLI / searching and installing OpenClaw skills from the ClawHub registry / the `clawhub` candy or its `clawdhub` alias | `/charly-openclaw:clawhub` |
| the headless OpenClaw gateway image / the `openclaw` box on the CachyOS base / deploying OpenClaw with no desktop or browser / the `check-openclaw-pod` bed / probing a running gateway from a plan | `/charly-openclaw:openclaw` |
| the OpenClaw gateway candy / the npm `openclaw@2026.11.3` pin and its node engine floor / the supervised `openclaw` service on :18789 and its `data` volume at `~/.openclaw` / the loopback-bound gateway and its socat port relay | `/charly-openclaw:openclaw-layer` |
| the `charly openwebui` management CLI / the `command:openwebui` + `kind:openwebui` plugin / `candy/plugin-openwebui` / saving or deploying a deployed Open WebUI configuration (models, connections, tool servers, code execution, RAG) through its HTTP API / an `openwebui:` config entity in a project charly.yml | `/charly-openwebui:openwebui-cli` |
| `charly pipeline` / agent workflow engine / kind:pipeline / pipeline run | `/charly-pipeline:pipeline` |
| `charly cp` / copy a file into a container / copy out of a container / podman cp | `/charly-pod-verbs:cp` |
| `charly restart` / restart a deployment / cycle a container | `/charly-pod-verbs:restart` |
| `charly volume` / list a deployment's volumes / reset a volume / wipe sidecar state / podman volume | `/charly-pod-verbs:volume` |
| punktfunk / game streaming host / Moonlight-compatible host / `punktfunk-host` units | `/charly-punktfunk:punktfunk-host` |
| qdrant server / vector search / the qdrant candy (`candy/qdrant`) / the qdrant pod / the `qdrant:` check verb / `charly qdrant` CLI / REST 6333 / gRPC 6334 / QDRANT__SERVICE__API_KEY | `/charly-qdrant:qdrant` |
| `charly qdrant` CLI (collections / points / snapshots / health / version) / the `qdrant:` check verb / the check-qdrant-pod bed / the qdrant box | `/charly-qdrant:qdrant-cli` |
| `charly review` / review a PR / PR verdict | `/charly-review:review` |
| pod-kde-nested / kde-nested / kde-nested-session / nested KDE Plasma session / KWin nested in a Wayland compositor / KDE_NESTED_HOST_DISPLAY / KDE_NESTED_BUS | `/charly-selkies:kde-nested` |
| pod-kde-vnc-cdp / the kde-vnc-cdp image / a KDE Plasma desktop over VNC that also serves Chrome DevTools Protocol (9222) and chrome-devtools-mcp (9224) / driving a VNC-visible KDE browser by CDP (cdp: verb, browser-open, chrome-restart, BROWSER_CDP_URL) or watching it over VNC (vnc: screenshot + OCR) | `/charly-selkies:kde-vnc-cdp` |
| the Strata box / the Qwen3.8-Flash-Next inference engine / an OpenAI- or Anthropic-compatible API on port 8080 / deploying a local 125B-class model server on one consumer GPU / a service that needs an OpenAI- or Anthropic-speaking endpoint on the host | `/charly-strata:strata` |
| the `charly strata` management CLI / the `command:strata` plugin / `candy/plugin-strata` / inspecting a running Strata engine from the host / listing its models, config, or catalogues / `charly strata config get` | `/charly-strata:strata-cli` |
| the strata layer / composing an image that must SERVE the Strata engine / the Strata released release artifacts / the engine component / the POD (CDI) GPU contract of the strata image | `/charly-strata:strata-layer` |
| crabbox CLI / crabbox binary / crabbox version / installing or verifying the CLI / composing the crabbox CLI candy into a box or choosing its provider surface / the crabbox containerd provider / containerd.image lease config / crabbox providers describe containerd | `/charly-tools:crabbox-cli` |
| `charly docs` / the opencharly.ai site / the opencharly/docs repo / `candy/docs-site` / the check-docs bed / Starlight/Astro | `/charly-tools:docs-site` |
| The dsh / DeepSeek Harness CLI or web UI, the `dsh` / `dsh-web` candies, `~/.dsh`, the dsh web UI's launch-token + Host/Origin trust fence, `--trusted-host`, exposing dsh web over Tailscale (`tailscale serve`), or `charly dsh status` web health | `/charly-tools:dsh` |
| `charly dsh` (status / profile list / plugin list) against a running deepseek-harness deployment, the compiled-in command:dsh plugin, or the `dsh:` check verb | `/charly-tools:dsh-cli` |
| The dsh-TUI / dsh-tui terminal UI plugin (`@deepseek-harness-tui/dsh-tui`), the `dsh-tui` / `dst` launcher, the `dsh-tui` dsh profile, `DSH_TUI_NO_LAUNCHPAD`, the terminal:tmux channel, or the check-dsh-tui-pod bed | `/charly-tools:dsh-tui` |
| Drafting a podcast or a two-host audio-overview script / A changelog digest or release-notes narration / Writing an episode for opencharly/news-podcast / Narrating landed change instead of making it / Gathering and proving the sources behind an episode (resolvers, receipts, gaps) | `/charly-tools:generate-podcast` |
| CachyOS images / `cachyos*` / `charly-cachyos` workstation profile / `box/cachyos` submodule | `/charly-vm:cachyos-bootstrap-vm` |
| Debian images / `debian*` / `box/debian` submodule | `/charly-vm:debian-debootstrap-vm` |
| Ubuntu images / `ubuntu*` / `box/ubuntu` submodule | `/charly-vm:ubuntu-debootstrap-vm` |
| `charly update` / `charly vm *` / VM entities in `vm.yml` or `vm:` / Managed `~/.config/charly/ssh_config` fragment / `charly vm create` writes Host stanza | `/charly-vm:vm` |
<!-- END GENERATED SKILL DISPATCHER -->
