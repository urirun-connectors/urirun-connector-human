# `human://` — konektor zadań dla ludzi (Human Task Provider)

SUMD - Structured Unified Markdown Descriptor for AI-aware project refactorization

## Contents

- [Metadata](#metadata)
- [Architecture](#architecture)
- [Call Graph](#call-graph)
- [Test Contracts](#test-contracts)
- [Refactoring Analysis](#refactoring-analysis)
- [Intent](#intent)

## Metadata

- **name**: `urirun-connector-human`
- **version**: `0.1.0`
- **python_requires**: `>=3.11`
- **ecosystem**: SUMD + DOQL + testql + taskfile
- **generated_from**: pyproject.toml, requirements.txt, testql(1), app.doql.less, project/(5 analysis files)

## Architecture

```
SUMD (description) → DOQL/source (code) → taskfile (automation) → testql (verification)
```

### DOQL Application Declaration (`app.doql.less`)

```less markpact:doql path=app.doql.less
// LESS format — define @variables here as needed

app {
  name: urirun-connector-human;
  version: 0.1.0;
}

env_vars {
  keys: URIRUN_HUMAN_PORT, URIRUN_HUMAN_HOST, URIRUN_HUMAN_NODE, URIRUN_HUMAN_LAN_IP;
}

deploy {
  target: pip;
}

environment[name="local"] {
  runtime: python;
  env_file: .env;
  python_version: >=3.11;
  vars: URIRUN_HUMAN_HOST, URIRUN_HUMAN_LAN_IP, URIRUN_HUMAN_NODE, URIRUN_HUMAN_PORT;
}
```

## Call Graph

*42 nodes · 51 edges · 9 modules · CC̄=3.6*

### Hubs (by degree)

| Function | CC | in | out | total |
|----------|----|----|-----|-------|
| `run_flow` *(in demo._shim)* | 12 ⚠ | 0 | 30 | **30** |
| `satisfy_precondition` *(in urirun_connector_human.handlers)* | 14 ⚠ | 0 | 24 | **24** |
| `poll_task` *(in urirun_connector_human.handlers)* | 17 ⚠ | 0 | 23 | **23** |
| `resolve_task` *(in urirun_connector_human.handlers)* | 22 ⚠ | 0 | 23 | **23** |
| `_advance` *(in demo._shim)* | 10 ⚠ | 2 | 18 | **20** |
| `fail` *(in urirun_connector_human._envelope)* | 2 | 18 | 1 | **19** |
| `request_task` *(in urirun_connector_human.handlers)* | 5 | 0 | 17 | **17** |
| `run_default` *(in demo.demo)* | 1 | 1 | 15 | **16** |

```toon markpact:analysis path=project/calls.toon.yaml
# code2llm call graph | /home/tom/github/if-uri/human-connector
# generated in 0.02s
# nodes: 42 | edges: 51 | modules: 9
# CC̄=3.6

HUBS[20]:
  demo._shim.run_flow
    CC=12  in:0  out:30  total:30
  urirun_connector_human.handlers.satisfy_precondition
    CC=14  in:0  out:24  total:24
  urirun_connector_human.handlers.poll_task
    CC=17  in:0  out:23  total:23
  urirun_connector_human.handlers.resolve_task
    CC=22  in:0  out:23  total:23
  demo._shim._advance
    CC=10  in:2  out:18  total:20
  urirun_connector_human._envelope.fail
    CC=2  in:18  out:1  total:19
  urirun_connector_human.handlers.request_task
    CC=5  in:0  out:17  total:17
  demo.demo.run_default
    CC=1  in:1  out:15  total:16
  urirun_connector_human.surface.serve
    CC=5  in:0  out:14  total:14
  demo.demo.run_fail_last
    CC=1  in:1  out:12  total:13
  urirun_connector_human.store.TaskStore.create_task
    CC=6  in:0  out:12  total:12
  demo._shim.dispatch
    CC=5  in:6  out:5  total:11
  demo.demo.run_serve
    CC=1  in:1  out:10  total:11
  demo._shim._ensure_satisfied
    CC=6  in:1  out:10  total:11
  urirun_connector_human._envelope.ok
    CC=1  in:9  out:1  total:10
  demo._shim.rollback
    CC=4  in:1  out:9  total:10
  demo.demo.main
    CC=4  in:0  out:9  total:9
  urirun_connector_human.handlers.claim_task
    CC=5  in:0  out:9  total:9
  urirun_connector_human.handlers.cancel_task
    CC=4  in:0  out:7  total:7
  demo.demo.reset_state
    CC=3  in:3  out:3  total:6

MODULES:
  demo._shim  [9 funcs]
    _advance  CC=10  out:18
    _dispatch  CC=2  out:1
    _ensure_satisfied  CC=6  out:10
    _inventory  CC=1  out:1
    _robot  CC=1  out:2
    await_resolution  CC=4  out:4
    dispatch  CC=5  out:5
    rollback  CC=4  out:9
    run_flow  CC=12  out:30
  demo.demo  [6 funcs]
    main  CC=4  out:9
    reset_state  CC=3  out:3
    run_default  CC=1  out:15
    run_fail_last  CC=1  out:12
    run_serve  CC=1  out:10
    start_surface  CC=1  out:3
  urirun_connector_human._env  [3 funcs]
    get_lan_ip  CC=4  out:5
    get_lan_url  CC=2  out:2
    get_port  CC=1  out:2
  urirun_connector_human._envelope  [2 funcs]
    fail  CC=2  out:1
    ok  CC=1  out:1
  urirun_connector_human.connector  [2 funcs]
    local_dispatch  CC=3  out:2
    resolve_handler  CC=3  out:2
  urirun_connector_human.episode  [3 funcs]
    _sha  CC=1  out:3
    environment_fingerprint  CC=2  out:3
    intent_signature  CC=2  out:4
  urirun_connector_human.handlers  [8 funcs]
    _infer_kind  CC=4  out:3
    _node_of  CC=3  out:2
    cancel_task  CC=4  out:7
    claim_task  CC=5  out:9
    poll_task  CC=17  out:23
    request_task  CC=5  out:17
    resolve_task  CC=22  out:23
    satisfy_precondition  CC=14  out:24
  urirun_connector_human.store  [7 funcs]
    append_event  CC=1  out:4
    cancel  CC=3  out:5
    claim  CC=3  out:5
    create_task  CC=6  out:12
    resolve  CC=5  out:6
    _new_id  CC=1  out:1
    _now  CC=1  out:1
  urirun_connector_human.surface  [2 funcs]
    _print_qr  CC=2  out:4
    serve  CC=5  out:14

EDGES:
  demo._shim.dispatch → demo._shim._inventory
  demo._shim.dispatch → demo._shim._robot
  demo._shim.dispatch → demo._shim._dispatch
  demo._shim._ensure_satisfied → demo._shim.dispatch
  demo._shim._ensure_satisfied → demo._shim.await_resolution
  demo._shim._advance → demo._shim._ensure_satisfied
  demo._shim._advance → demo._shim.await_resolution
  demo._shim._advance → demo._shim.dispatch
  demo._shim.rollback → demo._shim.dispatch
  demo._shim.rollback → demo._shim._advance
  demo._shim.run_flow → urirun_connector_human.episode.intent_signature
  demo._shim.run_flow → urirun_connector_human.episode.environment_fingerprint
  demo._shim.run_flow → demo._shim.dispatch
  demo._shim.run_flow → demo._shim._advance
  demo.demo.run_default → demo.demo.reset_state
  demo.demo.run_fail_last → demo.demo.reset_state
  demo.demo.run_serve → demo.demo.reset_state
  demo.demo.run_serve → demo.demo.start_surface
  demo.demo.main → demo.demo.run_serve
  demo.demo.main → demo.demo.run_fail_last
  demo.demo.main → demo.demo.run_default
  demo.demo.main → urirun_connector_human._env.get_port
  urirun_connector_human.store.TaskStore.create_task → urirun_connector_human.store._new_id
  urirun_connector_human.store.TaskStore.create_task → urirun_connector_human.store._now
  urirun_connector_human.store.TaskStore.claim → urirun_connector_human.store._now
  urirun_connector_human.store.TaskStore.resolve → urirun_connector_human.store._now
  urirun_connector_human.store.TaskStore.cancel → urirun_connector_human.store._now
  urirun_connector_human.store.TaskStore.append_event → urirun_connector_human.store._now
  urirun_connector_human.surface.serve → urirun_connector_human._env.get_lan_url
  urirun_connector_human.surface.serve → urirun_connector_human.surface._print_qr
  urirun_connector_human.surface.serve → urirun_connector_human._env.get_port
  urirun_connector_human.handlers.request_task → urirun_connector_human.handlers._node_of
  urirun_connector_human.handlers.request_task → urirun_connector_human.handlers._infer_kind
  urirun_connector_human.handlers.request_task → urirun_connector_human._envelope.ok
  urirun_connector_human.handlers.request_task → urirun_connector_human._envelope.fail
  urirun_connector_human.handlers.poll_task → urirun_connector_human._envelope.fail
  urirun_connector_human.handlers.poll_task → urirun_connector_human._envelope.ok
  urirun_connector_human.handlers.resolve_task → urirun_connector_human._envelope.ok
  urirun_connector_human.handlers.claim_task → urirun_connector_human._envelope.ok
  urirun_connector_human.handlers.claim_task → urirun_connector_human._envelope.fail
  urirun_connector_human.handlers.cancel_task → urirun_connector_human._envelope.ok
  urirun_connector_human.handlers.cancel_task → urirun_connector_human._envelope.fail
  urirun_connector_human.handlers.satisfy_precondition → urirun_connector_human.handlers._node_of
  urirun_connector_human.handlers.satisfy_precondition → urirun_connector_human.episode.environment_fingerprint
  urirun_connector_human.handlers.satisfy_precondition → urirun_connector_human._envelope.ok
  urirun_connector_human.handlers.satisfy_precondition → urirun_connector_human._envelope.fail
  urirun_connector_human.connector.local_dispatch → urirun_connector_human.connector.resolve_handler
  urirun_connector_human._env.get_lan_url → urirun_connector_human._env.get_port
  urirun_connector_human._env.get_lan_url → urirun_connector_human._env.get_lan_ip
  urirun_connector_human.episode.intent_signature → urirun_connector_human.episode._sha
```

## Test Contracts

*Scenarios as contract signatures — what the system guarantees.*

### Cli (1)

**`CLI Command Tests`**

## Refactoring Analysis

*Pre-refactoring snapshot — use this section to identify targets. Generated from `project/` toon files.*

### Call Graph & Complexity (`project/calls.toon.yaml`)

```toon markpact:analysis path=project/calls.toon.yaml
# code2llm call graph | /home/tom/github/if-uri/human-connector
# generated in 0.02s
# nodes: 42 | edges: 51 | modules: 9
# CC̄=3.6

HUBS[20]:
  demo._shim.run_flow
    CC=12  in:0  out:30  total:30
  urirun_connector_human.handlers.satisfy_precondition
    CC=14  in:0  out:24  total:24
  urirun_connector_human.handlers.poll_task
    CC=17  in:0  out:23  total:23
  urirun_connector_human.handlers.resolve_task
    CC=22  in:0  out:23  total:23
  demo._shim._advance
    CC=10  in:2  out:18  total:20
  urirun_connector_human._envelope.fail
    CC=2  in:18  out:1  total:19
  urirun_connector_human.handlers.request_task
    CC=5  in:0  out:17  total:17
  demo.demo.run_default
    CC=1  in:1  out:15  total:16
  urirun_connector_human.surface.serve
    CC=5  in:0  out:14  total:14
  demo.demo.run_fail_last
    CC=1  in:1  out:12  total:13
  urirun_connector_human.store.TaskStore.create_task
    CC=6  in:0  out:12  total:12
  demo._shim.dispatch
    CC=5  in:6  out:5  total:11
  demo.demo.run_serve
    CC=1  in:1  out:10  total:11
  demo._shim._ensure_satisfied
    CC=6  in:1  out:10  total:11
  urirun_connector_human._envelope.ok
    CC=1  in:9  out:1  total:10
  demo._shim.rollback
    CC=4  in:1  out:9  total:10
  demo.demo.main
    CC=4  in:0  out:9  total:9
  urirun_connector_human.handlers.claim_task
    CC=5  in:0  out:9  total:9
  urirun_connector_human.handlers.cancel_task
    CC=4  in:0  out:7  total:7
  demo.demo.reset_state
    CC=3  in:3  out:3  total:6

MODULES:
  demo._shim  [9 funcs]
    _advance  CC=10  out:18
    _dispatch  CC=2  out:1
    _ensure_satisfied  CC=6  out:10
    _inventory  CC=1  out:1
    _robot  CC=1  out:2
    await_resolution  CC=4  out:4
    dispatch  CC=5  out:5
    rollback  CC=4  out:9
    run_flow  CC=12  out:30
  demo.demo  [6 funcs]
    main  CC=4  out:9
    reset_state  CC=3  out:3
    run_default  CC=1  out:15
    run_fail_last  CC=1  out:12
    run_serve  CC=1  out:10
    start_surface  CC=1  out:3
  urirun_connector_human._env  [3 funcs]
    get_lan_ip  CC=4  out:5
    get_lan_url  CC=2  out:2
    get_port  CC=1  out:2
  urirun_connector_human._envelope  [2 funcs]
    fail  CC=2  out:1
    ok  CC=1  out:1
  urirun_connector_human.connector  [2 funcs]
    local_dispatch  CC=3  out:2
    resolve_handler  CC=3  out:2
  urirun_connector_human.episode  [3 funcs]
    _sha  CC=1  out:3
    environment_fingerprint  CC=2  out:3
    intent_signature  CC=2  out:4
  urirun_connector_human.handlers  [8 funcs]
    _infer_kind  CC=4  out:3
    _node_of  CC=3  out:2
    cancel_task  CC=4  out:7
    claim_task  CC=5  out:9
    poll_task  CC=17  out:23
    request_task  CC=5  out:17
    resolve_task  CC=22  out:23
    satisfy_precondition  CC=14  out:24
  urirun_connector_human.store  [7 funcs]
    append_event  CC=1  out:4
    cancel  CC=3  out:5
    claim  CC=3  out:5
    create_task  CC=6  out:12
    resolve  CC=5  out:6
    _new_id  CC=1  out:1
    _now  CC=1  out:1
  urirun_connector_human.surface  [2 funcs]
    _print_qr  CC=2  out:4
    serve  CC=5  out:14

EDGES:
  demo._shim.dispatch → demo._shim._inventory
  demo._shim.dispatch → demo._shim._robot
  demo._shim.dispatch → demo._shim._dispatch
  demo._shim._ensure_satisfied → demo._shim.dispatch
  demo._shim._ensure_satisfied → demo._shim.await_resolution
  demo._shim._advance → demo._shim._ensure_satisfied
  demo._shim._advance → demo._shim.await_resolution
  demo._shim._advance → demo._shim.dispatch
  demo._shim.rollback → demo._shim.dispatch
  demo._shim.rollback → demo._shim._advance
  demo._shim.run_flow → urirun_connector_human.episode.intent_signature
  demo._shim.run_flow → urirun_connector_human.episode.environment_fingerprint
  demo._shim.run_flow → demo._shim.dispatch
  demo._shim.run_flow → demo._shim._advance
  demo.demo.run_default → demo.demo.reset_state
  demo.demo.run_fail_last → demo.demo.reset_state
  demo.demo.run_serve → demo.demo.reset_state
  demo.demo.run_serve → demo.demo.start_surface
  demo.demo.main → demo.demo.run_serve
  demo.demo.main → demo.demo.run_fail_last
  demo.demo.main → demo.demo.run_default
  demo.demo.main → urirun_connector_human._env.get_port
  urirun_connector_human.store.TaskStore.create_task → urirun_connector_human.store._new_id
  urirun_connector_human.store.TaskStore.create_task → urirun_connector_human.store._now
  urirun_connector_human.store.TaskStore.claim → urirun_connector_human.store._now
  urirun_connector_human.store.TaskStore.resolve → urirun_connector_human.store._now
  urirun_connector_human.store.TaskStore.cancel → urirun_connector_human.store._now
  urirun_connector_human.store.TaskStore.append_event → urirun_connector_human.store._now
  urirun_connector_human.surface.serve → urirun_connector_human._env.get_lan_url
  urirun_connector_human.surface.serve → urirun_connector_human.surface._print_qr
  urirun_connector_human.surface.serve → urirun_connector_human._env.get_port
  urirun_connector_human.handlers.request_task → urirun_connector_human.handlers._node_of
  urirun_connector_human.handlers.request_task → urirun_connector_human.handlers._infer_kind
  urirun_connector_human.handlers.request_task → urirun_connector_human._envelope.ok
  urirun_connector_human.handlers.request_task → urirun_connector_human._envelope.fail
  urirun_connector_human.handlers.poll_task → urirun_connector_human._envelope.fail
  urirun_connector_human.handlers.poll_task → urirun_connector_human._envelope.ok
  urirun_connector_human.handlers.resolve_task → urirun_connector_human._envelope.ok
  urirun_connector_human.handlers.claim_task → urirun_connector_human._envelope.ok
  urirun_connector_human.handlers.claim_task → urirun_connector_human._envelope.fail
  urirun_connector_human.handlers.cancel_task → urirun_connector_human._envelope.ok
  urirun_connector_human.handlers.cancel_task → urirun_connector_human._envelope.fail
  urirun_connector_human.handlers.satisfy_precondition → urirun_connector_human.handlers._node_of
  urirun_connector_human.handlers.satisfy_precondition → urirun_connector_human.episode.environment_fingerprint
  urirun_connector_human.handlers.satisfy_precondition → urirun_connector_human._envelope.ok
  urirun_connector_human.handlers.satisfy_precondition → urirun_connector_human._envelope.fail
  urirun_connector_human.connector.local_dispatch → urirun_connector_human.connector.resolve_handler
  urirun_connector_human._env.get_lan_url → urirun_connector_human._env.get_port
  urirun_connector_human._env.get_lan_url → urirun_connector_human._env.get_lan_ip
  urirun_connector_human.episode.intent_signature → urirun_connector_human.episode._sha
```

### Code Analysis (`project/analysis.toon.yaml`)

```toon markpact:analysis path=project/analysis.toon.yaml
# code2llm | 18f 2301L | python:11,txt:2,shell:2,json:2,toml:1 | 2026-07-14
# generated in 0.01s
# CC̅=3.6 | critical:3/84 | dups:0 | cycles:0

HEALTH[3]:
  🟡 CC    do_GET CC=18 (limit:15)
  🟡 CC    poll_task CC=17 (limit:15)
  🟡 CC    resolve_task CC=22 (limit:15)

REFACTOR[1]:
  1. split 3 high-CC methods  (CC>15)

PIPELINES[50]:
  [1] Src [__init__]: __init__
      PURITY: 100% pure
  [2] Src [drain]: drain
      PURITY: 100% pure
  [3] Src [step]: step
      PURITY: 100% pure
  [4] Src [note]: note
      PURITY: 100% pure
  [5] Src [start_auto_worker]: start_auto_worker
      PURITY: 100% pure
  [6] Src [run_flow]: run_flow → intent_signature → _sha
      PURITY: 100% pure
  [7] Src [main]: main → run_serve → reset_state
      PURITY: 100% pure
  [8] Src [request_task]: request_task
      PURITY: 100% pure
  [9] Src [poll_task]: poll_task
      PURITY: 100% pure
  [10] Src [resolve_task]: resolve_task
      PURITY: 100% pure
  [11] Src [cancel_task]: cancel_task
      PURITY: 100% pure
  [12] Src [claim_task]: claim_task
      PURITY: 100% pure
  [13] Src [satisfy_precondition]: satisfy_precondition
      PURITY: 100% pure
  [14] Src [__init__]: __init__
      PURITY: 100% pure
  [15] Src [_conn]: _conn
      PURITY: 100% pure
  [16] Src [_init]: _init
      PURITY: 100% pure
  [17] Src [create_task]: create_task → _new_id
      PURITY: 100% pure
  [18] Src [get_task]: get_task
      PURITY: 100% pure
  [19] Src [list_open]: list_open
      PURITY: 100% pure
  [20] Src [claim]: claim → _now
      PURITY: 100% pure
  [21] Src [resolve]: resolve → _now
      PURITY: 100% pure
  [22] Src [cancel]: cancel → _now
      PURITY: 100% pure
  [23] Src [append_event]: append_event → _now
      PURITY: 100% pure
  [24] Src [events_since]: events_since
      PURITY: 100% pure
  [25] Src [latest_seq]: latest_seq
      PURITY: 100% pure
  [26] Src [_row_to_task]: _row_to_task
      PURITY: 100% pure
  [27] Src [_send]: _send
      PURITY: 100% pure
  [28] Src [_json]: _json
      PURITY: 100% pure
  [29] Src [do_GET]: do_GET → _qr_png
      PURITY: 100% pure
  [30] Src [do_POST]: do_POST
      PURITY: 100% pure
  [31] Src [serve]: serve → get_lan_url → get_port
      PURITY: 100% pure
  [32] Src [request_task]: request_task → _node_of
      PURITY: 100% pure
  [33] Src [poll_task]: poll_task → fail
      PURITY: 100% pure
  [34] Src [resolve_task]: resolve_task → ok
      PURITY: 100% pure
  [35] Src [claim_task]: claim_task → ok
      PURITY: 100% pure
  [36] Src [cancel_task]: cancel_task → ok
      PURITY: 100% pure
  [37] Src [satisfy_precondition]: satisfy_precondition → _node_of
      PURITY: 100% pure
  [38] Src [_bind]: _bind
      PURITY: 100% pure
  [39] Src [local_dispatch]: local_dispatch → resolve_handler
      PURITY: 100% pure
  [40] Src [build_connector]: build_connector
      PURITY: 100% pure
  [41] Src [_load_dotenv]: _load_dotenv
      PURITY: 100% pure
  [42] Src [__init__]: __init__
      PURITY: 100% pure
  [43] Src [_load]: _load
      PURITY: 100% pure
  [44] Src [_flush]: _flush
      PURITY: 100% pure
  [45] Src [remember_episode]: remember_episode
      PURITY: 100% pure
  [46] Src [known_good_episode]: known_good_episode
      PURITY: 100% pure
  [47] Src [remember_proof]: remember_proof
      PURITY: 100% pure
  [48] Src [recall_proof]: recall_proof
      PURITY: 100% pure
  [49] Src [drift]: drift
      PURITY: 100% pure
  [50] Src [forget]: forget
      PURITY: 100% pure

LAYERS:
  demo/                           CC̄=3.6    ←in:0  →out:3
  │ _shim                      260L  1C   14m  CC=12     ←0
  │ demo                       120L  0C    6m  CC=4      ←0
  │
  urirun_connector_human/         CC̄=3.6    ←in:3  →out:0
  │ !! surface                    517L  1C    8m  CC=18     ←0
  │ !! handlers                   366L  0C    9m  CC=22     ←0
  │ store                      267L  1C   15m  CC=10     ←0
  │ urirun_bridge              220L  0C    7m  CC=1      ←0
  │ episode                    120L  1C   12m  CC=4      ←2
  │ connector                   90L  0C    4m  CC=4      ←0
  │ _env                        63L  0C    6m  CC=9      ←2
  │ bindings.json               51L  0C    0m  CC=0.0    ←0
  │ _envelope                   36L  0C    3m  CC=2      ←1
  │ __init__                    24L  0C    0m  CC=0.0    ←0
  │
  ./                              CC̄=0.0    ←in:0  →out:0
  │ project.sh                  66L  0C    0m  CC=0.0    ←0
  │ pyproject.toml              13L  0C    0m  CC=0.0    ←0
  │ local.dev.txt                8L  0C    0m  CC=0.0    ←0
  │ tree.sh                      4L  0C    0m  CC=0.0    ←0
  │ requirements.txt             2L  0C    0m  CC=0.0    ←0
  │
  flows/                          CC̄=0.0    ←in:0  →out:0
  │ fulfillment_cell.flow.json    74L  0C    0m  CC=0.0    ←0
  │

COUPLING:
                                            demo  urirun_connector_human
                    demo                      ──                       3
  urirun_connector_human                      ←3                      ──
  CYCLES: none

EXTERNAL:
  validation: run `vallm batch .` → validation.toon
  duplication: run `redup scan .` → duplication.toon
```

### Duplication (`project/duplication.toon.yaml`)

```toon markpact:analysis path=project/duplication.toon.yaml
# redup/duplication | 1 groups | 11f 2083L | 2026-07-14

SUMMARY:
  files_scanned: 11
  total_lines:   2083
  dup_groups:    1
  dup_fragments: 2
  saved_lines:   4
  scan_ms:       390

HOTSPOTS[2] (files with most duplication):
  urirun_connector_human/episode.py  dup=4L  groups=1  frags=1  (0.2%)
  urirun_connector_human/store.py  dup=4L  groups=1  frags=1  (0.2%)

DUPLICATES[1] (ranked by impact):
  [F0001]   FUZZ  __init__  L=4 N=2 saved=4 sim=0.91
      urirun_connector_human/episode.py:60-63  (__init__)
      urirun_connector_human/store.py:38-41  (__init__)

REFACTOR[1] (ranked by priority):
  [1] ○ extract_function   → urirun_connector_human/utils/__init__.py
      WHY: 2 occurrences of 4-line block across 2 files — saves 4 lines
      FILES: urirun_connector_human/episode.py, urirun_connector_human/store.py

EFFORT_ESTIMATE (total ≈ 0.1h):
  easy   __init__                            saved=4L  ~8min

METRICS-TARGET:
  dup_groups:  1 → 0
  saved_lines: 4 lines recoverable
```

### Evolution / Churn (`project/evolution.toon.yaml`)

```toon markpact:analysis path=project/evolution.toon.yaml
# code2llm/evolution | 84 func | 10f | 2026-07-14
# generated in 0.00s

NEXT[4] (ranked by impact):
  [1] !! SPLIT           urirun_connector_human/surface.py
      WHY: 517L, 1 classes, max CC=18
      EFFORT: ~4h  IMPACT: 9306

  [2] !  SPLIT-FUNC      Handler.do_GET  CC=18  fan=23
      WHY: CC=18 exceeds 15
      EFFORT: ~1h  IMPACT: 414

  [3] !  SPLIT-FUNC      resolve_task  CC=22  fan=8
      WHY: CC=22 exceeds 15
      EFFORT: ~1h  IMPACT: 176

  [4] !  SPLIT-FUNC      poll_task  CC=17  fan=10
      WHY: CC=17 exceeds 15
      EFFORT: ~1h  IMPACT: 170


RISKS[1]:
  ⚠ Splitting urirun_connector_human/surface.py may break 8 import paths

METRICS-TARGET:
  CC̄:          3.6 → ≤2.5
  max-CC:      22 → ≤11
  god-modules: 1 → 0
  high-CC(≥15): 3 → ≤1
  hub-types:   0 → ≤0

PATTERNS (language parser shared logic):
  _extract_declarations() in base.py — unified extraction for:
    - TypeScript: interfaces, types, classes, functions, arrow funcs
    - PHP: namespaces, traits, classes, functions, includes
    - Ruby: modules, classes, methods, requires
    - C++: classes, structs, functions, #includes
    - C#: classes, interfaces, methods, usings
    - Java: classes, interfaces, methods, imports
    - Go: packages, functions, structs
    - Rust: modules, functions, traits, use statements

  Shared regex patterns per language:
    - import: language-specific import/require/using patterns
    - class: class/struct/trait declarations with inheritance
    - function: function/method signatures with visibility
    - brace_tracking: for C-family languages ({ })
    - end_keyword_tracking: for Ruby (module/class/def...end)

  Benefits:
    - Consistent extraction logic across all languages
    - Reduced code duplication (~70% reduction in parser LOC)
    - Easier maintenance: fix once, apply everywhere
    - Standardized FunctionInfo/ClassInfo models

HISTORY:
  prev CC̄=3.6 → now CC̄=3.6
```

## Intent

human:// connector for urirun — turns human-in-the-loop tasks into first-class URI steps
