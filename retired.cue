// The corpus's RETIREMENT list — repos the corpus must never publish from again, whatever stale
// pin still names them. Validated against plugin-marketplace's `#Retired`; a retired ref declared
// by this repo's own refs list is an authoring contradiction and fails the generation.
//
// A retired repo is retired, not deleted: its tags stay cloneable, which is exactly why the list
// exists (opencharly/plugin-marketplace#63).
retired: [
	// Retired by opencharly/opencharly#1292; the refs list still named them.
	"github.com/opencharly/pod-jupyter-ml",
	"github.com/opencharly/pod-unsloth-studio",
	"github.com/opencharly/pod-marimo",
	// The desktop/selkies/maps/AgentTeams closure retired by opencharly/opencharly#1293.
	// Archived/drained skill sources the closure's cards come from; a stale tag
	// must never republish their cards.
	"github.com/opencharly/layer-charly-selkies",
	"github.com/opencharly/layer-charly-filebrowser",
	"github.com/opencharly/layer-a11y-tools",
	"github.com/opencharly/layer-agentteams",
	"github.com/opencharly/layer-agentteams-cli",
	"github.com/opencharly/layer-agentteams-openclaw",
	"github.com/opencharly/layer-agentteams-snapshot",
	"github.com/opencharly/layer-android-apidemos",
	"github.com/opencharly/layer-android-sdk",
	"github.com/opencharly/layer-android-test-apps",
	"github.com/opencharly/layer-chrome-sway",
	"github.com/opencharly/layer-cstream-desktop",
	"github.com/opencharly/layer-debug-tools",
	"github.com/opencharly/layer-fastfetch",
	"github.com/opencharly/layer-gst-wayland-display",
	"github.com/opencharly/layer-heroic",
	"github.com/opencharly/layer-maplibre-versatiles-styler",
	"github.com/opencharly/layer-notebook-osm",
	"github.com/opencharly/layer-pavucontrol",
	"github.com/opencharly/layer-selkies-kde-desktop",
	"github.com/opencharly/layer-shortbread",
	"github.com/opencharly/layer-steam",
	"github.com/opencharly/layer-sway-desktop",
	"github.com/opencharly/layer-sway-desktop-vnc",
	"github.com/opencharly/layer-thunar",
	"github.com/opencharly/layer-versatiles-fonts",
	"github.com/opencharly/layer-versatiles-style",
	"github.com/opencharly/layer-wf-recorder",
	"github.com/opencharly/layer-wl-overlay",
	"github.com/opencharly/layer-wl-record-pixelflux",
	"github.com/opencharly/layer-wl-screenshot-grim",
	"github.com/opencharly/layer-wl-screenshot-pixelflux",
	"github.com/opencharly/layer-wl-tools",
	"github.com/opencharly/layer-xdg-portal",
	"github.com/opencharly/layer-xfce4-terminal",
	"github.com/opencharly/pi-asciinema",
	"github.com/opencharly/pi-fabric",
	"github.com/opencharly/pi-lsp",
	"github.com/opencharly/pi-review-action",
	"github.com/opencharly/pod-agentteams-controller",
	"github.com/opencharly/pod-agentteams-element",
	"github.com/opencharly/pod-agentteams-higress",
	"github.com/opencharly/pod-agentteams-manager",
	"github.com/opencharly/pod-agentteams-matrix",
	"github.com/opencharly/pod-agentteams-minio",
	"github.com/opencharly/pod-agentteams-worker",
	"github.com/opencharly/pod-airflow",
	"github.com/opencharly/pod-android-emulator-layer",
	"github.com/opencharly/pod-appium-server",
	"github.com/opencharly/pod-charly-versa",
	"github.com/opencharly/pod-chrome-devtools-mcp",
	"github.com/opencharly/pod-chrome-headless",
	"github.com/opencharly/pod-crabbox-browser",
	"github.com/opencharly/pod-cstream",
	"github.com/opencharly/pod-filebrowser",
	"github.com/opencharly/pod-hyprland",
	"github.com/opencharly/pod-kde-selkies",
	"github.com/opencharly/pod-labwc",
	"github.com/opencharly/pod-maputnik",
	"github.com/opencharly/pod-osm-tools",
	"github.com/opencharly/pod-pmtiles-viewer",
	"github.com/opencharly/pod-selkies",
	"github.com/opencharly/pod-selkies-core",
	"github.com/opencharly/pod-selkies-desktop",
	"github.com/opencharly/pod-swaync",
	"github.com/opencharly/pod-versatiles",
	"github.com/opencharly/pod-versatiles-frontend",
	"github.com/opencharly/pod-waybar",
	"github.com/opencharly/pod-waybar-labwc",
	"github.com/opencharly/rpiv-todo",
	"github.com/opencharly/vm-nvidia",
	// ML folded into `immich` itself (Immich v3.4.2): the separate ML pod is archived, and old
	// distro trees still compose it from stale pins (opencharly/opencharly#1225).
	"github.com/opencharly/pod-immich-ml",
	// The drained immich concept carrier. Its current tag publishes nothing (the candy is a
	// documented no-op after the drain), but an old tag still carries `immich-ml-layer`, whose
	// body composes the retired pod above — a live skill pointing at a retired repo.
	"github.com/opencharly/layer-charly-immich",
	// The Android/JetKVM retirement (opencharly/opencharly#1318, operator decision 2026-11-27;
	// no replacement): these four REPOS are retired. Their cards are gone from the live owner
	// (`layer-charly-check`), but their old tags stay cloneable, so a stale pin still naming one
	// must never republish its cards.
	"github.com/opencharly/plugin-adb",
	"github.com/opencharly/plugin-appium",
	"github.com/opencharly/plugin-jetkvm",
	"github.com/opencharly/charly-jetkvm",
	// The Jupyter/notebook/unsloth retirement (opencharly/opencharly#1358): these nine REPOS
	// are retired, not deleted, and their tags stay cloneable. Eight held a pin in this repo's
	// refs list and are dropped there in the same change; `layer-notebook-graph` never had a
	// pin of its own, and is named HERE so a stale subpath pin in another source's closure can
	// never republish it. `layer-llama-cpp` is NOT retired: the operator ruled its `llama-cpp`
	// skill out of the retired family, and it moved to `family: ollama`.
	"github.com/opencharly/pod-jupyter",
	"github.com/opencharly/layer-jupyter-mcp",
	"github.com/opencharly/layer-unsloth",
	"github.com/opencharly/layer-notebook-graph",
	"github.com/opencharly/layer-notebook-templates",
	"github.com/opencharly/layer-notebook-finetuning",
	"github.com/opencharly/layer-notebook-ollama",
	"github.com/opencharly/layer-notebook-openrouter",
	"github.com/opencharly/layer-notebook-llm-on-supercomputers",
	// The Alpine/OpenWrt, AI-CLI, tool, Cua, punktfunk and hermes-full retirement
	// (opencharly/opencharly#1419, operator decision 2026-12-02): these eighteen REPOS are
	// archived, not deleted, and their tags stay cloneable. Thirteen held a pin in this repo's
	// refs list and are dropped there in the same change; the others are named HERE so a stale
	// subpath pin in another source's closure can never republish them.
	"github.com/opencharly/charly-alpine",
	"github.com/opencharly/charly-openwrt",
	"github.com/opencharly/layer-blogwatcher",
	"github.com/opencharly/layer-gogcli",
	"github.com/opencharly/layer-himalaya",
	"github.com/opencharly/layer-ordercli",
	"github.com/opencharly/layer-sag",
	"github.com/opencharly/layer-songsee",
	"github.com/opencharly/layer-wacli",
	"github.com/opencharly/layer-gemini",
	// `layer-kimi` is in this list: no pin publishes its `kimi` coder card, whether the pin
	// is declared directly or reached through another source's closure.
	"github.com/opencharly/layer-kimi",
	"github.com/opencharly/layer-forgecode",
	"github.com/opencharly/layer-oracle",
	"github.com/opencharly/layer-cua",
	"github.com/opencharly/plugin-cua",
	"github.com/opencharly/plugin-punktfunk",
	"github.com/opencharly/layer-punktfunk",
	"github.com/opencharly/layer-punktfunk-client",
	"github.com/opencharly/pod-hermes-full",
	// Retired by opencharly/opencharly#438, #450 and #203; archived by the keeper's decision on
	// opencharly/opencharly#1465 (all five carry RETIRED READMEs and are unpinned).
	"github.com/opencharly/layer-charly-openclaw",
	"github.com/opencharly/layer-openclaw-full",
	"github.com/opencharly/layer-openclaw-full-ml",
	"github.com/opencharly/pod-openclaw",
	"github.com/opencharly/plugin-group",
	// Retired by opencharly/opencharly#2302: the Lobster plugin with its fork, and the example plugins.
	"github.com/opencharly/lobster",
	"github.com/opencharly/plugin-example",
	"github.com/opencharly/plugin-example-bootstrap",
	"github.com/opencharly/plugin-example-builder",
	"github.com/opencharly/plugin-example-command",
	"github.com/opencharly/plugin-example-deploy",
	"github.com/opencharly/plugin-example-dispatch",
	"github.com/opencharly/plugin-example-external",
	"github.com/opencharly/plugin-example-kind",
	"github.com/opencharly/plugin-example-lifecycle",
	"github.com/opencharly/plugin-example-require",
	"github.com/opencharly/plugin-example-step",
	"github.com/opencharly/plugin-example-stepkind",
	"github.com/opencharly/plugin-example-structkind",
	"github.com/opencharly/plugin-examplerunverb",
	"github.com/opencharly/plugin-lobster",
]

// Individual CARDS whose thing was consolidated or removed while its owner repo lives on
// (opencharly/plugin-marketplace#64). Their nodes survive only in the owners' OLD tags; without
// this list a stale edge could republish them, and the docs generator would project them.
retired_skills: [
	// The moved `llama-cpp` card under its OLD family/name, still reachable from stale
	// `layer-llama-cpp` tags that sibling sources pin (opencharly/plugin-marketplace#71).
	// The dedupe key includes the family, so without this the moved card cannot merge with the
	// stale one and the generation refuses it.
	"jupyter/llama-cpp",
	// The stale jupyter-ml-notebook card: its owner (distro-fedora) deleted it at #137.
	"jupyter/jupyter-ml-notebook",
	// The AgentTeams phantoms: plugin-agentteams' main carries no skill; only old tags do.
	"agentteams/agentteams",
	"agentteams/agentteams-cli",
	// Cards whose owner repo survives but whose node was removed by the same retirement.
	"versa/versa",
	"selkies/selkies-kde",
	"selkies/selkies-kde-nvidia",
	"selkies/selkies-labwc",
	"selkies/selkies-labwc-nvidia",
	"selkies/sway-browser-vnc",
	// layer-openclaw publishes one `openclaw` candy/box; these four describe variants that were
	// consolidated into it.
	"openclaw/openclaw-desktop",
	"openclaw/openclaw-full",
	"openclaw/openclaw-full-layer",
	"openclaw/openclaw-full-ml-layer",
	// pod-herdr publishes the skill as `herdr-box` now.
	"automation/herdr",
	// distro-fedora's current tree carries neither.
	"coder/fedora-coder",
	"distros/fedora-test",
	// No live coder owner publishes them: distro-debian and distro-ubuntu carry neither card,
	// and the references they had in other coder skills were removed with them.
	"coder/debian-coder",
	"coder/ubuntu-coder",
	// The same Android/JetKVM retirement removed these four CARDS under a LIVE owner:
	// `layer-charly-check` survives and still publishes the rest of the `check/` family, but
	// these four verb cards exist only in its OLD tags.
	"check/adb",
	"check/android",
	"check/appium",
	"check/jetkvm",
	// The #1419 retirement removed these three CARDS under LIVE owners: `layer-charly-check`
	// (the `cua` verb card; plugin-cua is retired), `pod-hermes` (the `hermes` card of the
	// deleted `hermes` box; the candy keeps `hermes-layer`) and `distro-arch` (the deleted
	// `arch-coder` box). They survive only in those owners' OLD tags.
	"check/cua",
	"hermes/hermes",
	"coder/arch-coder",
]
