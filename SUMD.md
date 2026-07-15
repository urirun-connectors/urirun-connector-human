# `human://` — konektor zadań dla ludzi (Human Task Provider)

human:// connector for urirun — turns human-in-the-loop tasks into first-class URI steps

## Contents

- [Metadata](#metadata)
- [Architecture](#architecture)
- [Interfaces](#interfaces)
- [Configuration](#configuration)
- [Deployment](#deployment)
- [Code Analysis](#code-analysis)
- [Call Graph](#call-graph)
- [Test Contracts](#test-contracts)
- [Intent](#intent)

## Metadata

- **name**: `urirun-connector-human`
- **version**: `0.1.0`
- **python_requires**: `>=3.11`
- **ecosystem**: SUMD + DOQL + testql + taskfile
- **generated_from**: pyproject.toml, requirements.txt, testql(1), app.doql.less, project/(3 analysis files)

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

## Interfaces

### testql Scenarios

#### `testql-scenarios/generated-cli-tests.testql.toon.yaml`

```toon markpact:testql path=testql-scenarios/generated-cli-tests.testql.toon.yaml
# SCENARIO: CLI Command Tests
# TYPE: cli
# GENERATED: true

CONFIG[2]{key, value}:
  cli_command, python -m human-connector
  timeout_ms, 10000

# Test 1: CLI help command
SHELL "python -m human-connector --help" 5000
ASSERT_EXIT_CODE 0
ASSERT_STDOUT_CONTAINS "usage"

# Test 2: CLI version command
SHELL "python -m human-connector --version" 5000
ASSERT_EXIT_CODE 0

# Test 3: CLI main workflow (dry-run)
SHELL "python -m human-connector --help" 10000
ASSERT_EXIT_CODE 0
```

## Configuration

```yaml
project:
  name: urirun-connector-human
  version: 0.1.0
  env: local
```

## Deployment

```bash markpact:run
pip install urirun-connector-human

# development install
pip install -e .[dev]
```

### Requirements Files

#### `requirements.txt`

- `qrcode>=8.0`
- `pillow>=10.0`

## Code Analysis

### `project/map.toon.yaml`

```toon markpact:analysis path=project/map.toon.yaml
# human-connector | 18f 2301L | txt:2,toml:1,shell:2,python:11,json:2 | 2026-07-14
# generated in 0.00s
# stats: 84 func | 0 cls | 18 mod | CC̄=3.6 | critical:3 | cycles:0
# alerts[5]: fan-out Handler.do_GET=23; CC resolve_task=22; fan-out run_flow=19; CC Handler.do_GET=18; CC poll_task=17
# hotspots[5]: Handler.do_GET fan=23; run_flow fan=19; Handler.do_POST fan=16; satisfy_precondition fan=13; _load_dotenv fan=12
# evolution: CC̄ 3.6→3.6 (flat 0.0)
# Keys: M=modules, D=details, i=imports, e=exports, c=classes, f=functions, m=methods
M[18]:
  demo/_shim.py,260
  demo/demo.py,120
  flows/fulfillment_cell.flow.json,74
  local.dev.txt,8
  project.sh,66
  pyproject.toml,13
  requirements.txt,2
  tree.sh,4
  urirun_connector_human/__init__.py,24
  urirun_connector_human/_env.py,63
  urirun_connector_human/_envelope.py,36
  urirun_connector_human/bindings.json,51
  urirun_connector_human/connector.py,90
  urirun_connector_human/episode.py,120
  urirun_connector_human/handlers.py,366
  urirun_connector_human/store.py,267
  urirun_connector_human/surface.py,517
  urirun_connector_human/urirun_bridge.py,220
D:
  urirun_connector_human/handlers.py:
    e: _node_of,_surface_links,_infer_kind,request_task,poll_task,resolve_task,claim_task,cancel_task,satisfy_precondition
    _node_of(payload;default)
    _surface_links(node;task_id)
    _infer_kind(payload)
    request_task(payload;store;memory)
    poll_task(payload;store;memory)
    resolve_task(payload;store;memory)
    claim_task(payload;store;memory)
    cancel_task(payload;store;memory)
    satisfy_precondition(payload;store;memory)
  urirun_connector_human/surface.py:
    e: Handler,_qr_png,_print_qr,serve
    Handler(BaseHTTPRequestHandler): _send(3),_json(2),log_message(0),do_GET(0),do_POST(0)
    _qr_png(url)
    _print_qr(url)
    serve(port;host;node)
  demo/_shim.py:
    e: EventBus,_inventory,_robot,_dispatch,dispatch,start_auto_worker,await_resolution,_ensure_satisfied,_advance,rollback,run_flow
    EventBus: __init__(1),drain(0),step(3),note(1)
    _inventory(uri;payload)
    _robot(uri;payload)
    _dispatch(uri;payload)
    dispatch(uri;payload)
    start_auto_worker(store)
    await_resolution(store;task_id;timeout)
    _ensure_satisfied(provider;ppayload;bus;store)
    _advance(result;uri;payload;bus;store)
    rollback(ledger;bus;store)
    run_flow(flow;bus;memory;store)
  urirun_connector_human/store.py:
    e: TaskStore,_now,_new_id
    TaskStore: __init__(1),_conn(0),_init(0),create_task(0),get_task(1),list_open(1),claim(2),resolve(1),cancel(2),append_event(0),events_since(2),latest_seq(1),_row_to_task(0)
    _now()
    _new_id(prefix)
  urirun_connector_human/_env.py:
    e: _load_dotenv,get_port,get_host,get_node,get_lan_ip,get_lan_url
    _load_dotenv()
    get_port()
    get_host()
    get_node()
    get_lan_ip()
    get_lan_url(port)
  demo/demo.py:
    e: reset_state,start_surface,run_default,run_fail_last,run_serve,main
    reset_state()
    start_surface(port)
    run_default()
    run_fail_last()
    run_serve(port)
    main(argv)
  urirun_connector_human/connector.py:
    e: _bind,resolve_handler,local_dispatch,build_connector
    _bind(fn)
    resolve_handler(uri)
    local_dispatch(uri;payload)
    build_connector()
  urirun_connector_human/episode.py:
    e: TwinMemory,_sha,intent_signature,environment_fingerprint
    TwinMemory: __init__(1),_load(0),_flush(0),remember_episode(3),known_good_episode(2),remember_proof(3),recall_proof(2),drift(2),forget(1)
    _sha(text;prefix;length)
    intent_signature(goal)
    environment_fingerprint(profile)
  urirun_connector_human/_envelope.py:
    e: ok,fail,verification
    ok()
    fail(error_type;message;uri)
    verification(contract;ok_;expected;actual)
  urirun_connector_human/urirun_bridge.py:
    e: request_task,poll_task,resolve_task,cancel_task,claim_task,satisfy_precondition,urirun_bindings
    request_task()
    poll_task()
    resolve_task()
    cancel_task()
    claim_task()
    satisfy_precondition()
    urirun_bindings()
  local.dev.txt:
  requirements.txt:
  pyproject.toml:
  tree.sh:
  project.sh:
  urirun_connector_human/__init__.py:
  urirun_connector_human/bindings.json:
  flows/fulfillment_cell.flow.json:
```

### `project/logic.pl`

```prolog markpact:analysis path=project/logic.pl
% ── Project Metadata ─────────────────────────────────────
project_metadata('human-connector', '0.1.0', 'python').

% ── Project Files ────────────────────────────────────────
project_file('app.doql.less', 22, 'less').
project_file('demo/_shim.py', 261, 'python').
project_file('demo/demo.py', 121, 'python').
project_file('project.sh', 66, 'shell').
project_file('tree.sh', 5, 'shell').
project_file('urirun_connector_human/__init__.py', 25, 'python').
project_file('urirun_connector_human/_env.py', 64, 'python').
project_file('urirun_connector_human/_envelope.py', 37, 'python').
project_file('urirun_connector_human/connector.py', 91, 'python').
project_file('urirun_connector_human/episode.py', 121, 'python').
project_file('urirun_connector_human/handlers.py', 367, 'python').
project_file('urirun_connector_human/store.py', 268, 'python').
project_file('urirun_connector_human/surface.py', 518, 'python').
project_file('urirun_connector_human/urirun_bridge.py', 221, 'python').

% ── Python Functions ─────────────────────────────────────
python_function('demo/_shim.py', '_inventory', 2, 1, 1).
python_function('demo/_shim.py', '_robot', 2, 1, 1).
python_function('demo/_shim.py', '_dispatch', 2, 2, 1).
python_function('demo/_shim.py', 'dispatch', 2, 5, 5).
python_function('demo/_shim.py', 'start_auto_worker', 1, 2, 11).
python_function('demo/_shim.py', 'await_resolution', 3, 4, 3).
python_function('demo/_shim.py', '_ensure_satisfied', 4, 6, 5).
python_function('demo/_shim.py', '_advance', 5, 10, 7).
python_function('demo/_shim.py', 'rollback', 3, 4, 7).
python_function('demo/_shim.py', 'run_flow', 4, 12, 15).
python_function('demo/demo.py', 'reset_state', 0, 3, 3).
python_function('demo/demo.py', 'start_surface', 1, 1, 3).
python_function('demo/demo.py', 'run_default', 0, 1, 6).
python_function('demo/demo.py', 'run_fail_last', 0, 1, 9).
python_function('demo/demo.py', 'run_serve', 1, 1, 6).
python_function('demo/demo.py', 'main', 1, 4, 7).
python_function('urirun_connector_human/_env.py', '_load_dotenv', 0, 9, 9).
python_function('urirun_connector_human/_env.py', 'get_port', 0, 1, 2).
python_function('urirun_connector_human/_env.py', 'get_host', 0, 1, 1).
python_function('urirun_connector_human/_env.py', 'get_node', 0, 1, 1).
python_function('urirun_connector_human/_env.py', 'get_lan_ip', 0, 4, 5).
python_function('urirun_connector_human/_env.py', 'get_lan_url', 1, 2, 2).
python_function('urirun_connector_human/_envelope.py', 'ok', 0, 1, 1).
python_function('urirun_connector_human/_envelope.py', 'fail', 3, 2, 1).
python_function('urirun_connector_human/_envelope.py', 'verification', 4, 1, 2).
python_function('urirun_connector_human/connector.py', '_bind', 1, 1, 1).
python_function('urirun_connector_human/connector.py', 'resolve_handler', 1, 3, 2).
python_function('urirun_connector_human/connector.py', 'local_dispatch', 2, 3, 2).
python_function('urirun_connector_human/connector.py', 'build_connector', 0, 4, 4).
python_function('urirun_connector_human/episode.py', '_sha', 3, 1, 3).
python_function('urirun_connector_human/episode.py', 'intent_signature', 1, 2, 4).
python_function('urirun_connector_human/episode.py', 'environment_fingerprint', 1, 2, 3).
python_function('urirun_connector_human/handlers.py', '_node_of', 2, 3, 1).
python_function('urirun_connector_human/handlers.py', '_surface_links', 2, 1, 0).
python_function('urirun_connector_human/handlers.py', '_infer_kind', 1, 4, 1).
python_function('urirun_connector_human/handlers.py', 'request_task', 3, 5, 9).
python_function('urirun_connector_human/handlers.py', 'poll_task', 3, 17, 7).
python_function('urirun_connector_human/handlers.py', 'resolve_task', 3, 22, 5).
python_function('urirun_connector_human/handlers.py', 'claim_task', 3, 5, 4).
python_function('urirun_connector_human/handlers.py', 'cancel_task', 3, 4, 4).
python_function('urirun_connector_human/handlers.py', 'satisfy_precondition', 3, 14, 12).
python_function('urirun_connector_human/store.py', '_now', 0, 1, 1).
python_function('urirun_connector_human/store.py', '_new_id', 1, 1, 1).
python_function('urirun_connector_human/surface.py', '_qr_png', 1, 2, 4).
python_function('urirun_connector_human/surface.py', '_print_qr', 1, 2, 4).
python_function('urirun_connector_human/surface.py', 'serve', 3, 5, 8).
python_function('urirun_connector_human/urirun_bridge.py', 'request_task', 0, 1, 1).
python_function('urirun_connector_human/urirun_bridge.py', 'poll_task', 0, 1, 1).
python_function('urirun_connector_human/urirun_bridge.py', 'resolve_task', 0, 1, 1).
python_function('urirun_connector_human/urirun_bridge.py', 'cancel_task', 0, 1, 1).
python_function('urirun_connector_human/urirun_bridge.py', 'claim_task', 0, 1, 1).
python_function('urirun_connector_human/urirun_bridge.py', 'satisfy_precondition', 0, 1, 1).
python_function('urirun_connector_human/urirun_bridge.py', 'urirun_bindings', 0, 1, 0).

% ── Python Classes ───────────────────────────────────────
python_class('demo/_shim.py', 'EventBus').
python_method('EventBus', '__init__', 1, 2, 2).
python_method('EventBus', 'drain', 0, 5, 3).
python_method('EventBus', 'step', 3, 6, 4).
python_method('EventBus', 'note', 1, 1, 2).
python_class('urirun_connector_human/episode.py', 'TwinMemory').
python_method('TwinMemory', '__init__', 1, 2, 3).
python_method('TwinMemory', '_load', 0, 3, 3).
python_method('TwinMemory', '_flush', 0, 1, 2).
python_method('TwinMemory', 'remember_episode', 3, 1, 2).
python_method('TwinMemory', 'known_good_episode', 2, 2, 1).
python_method('TwinMemory', 'remember_proof', 3, 1, 2).
python_method('TwinMemory', 'recall_proof', 2, 2, 1).
python_method('TwinMemory', 'drift', 2, 4, 2).
python_method('TwinMemory', 'forget', 1, 4, 3).
python_class('urirun_connector_human/store.py', 'TaskStore').
python_method('TaskStore', '__init__', 1, 2, 3).
python_method('TaskStore', '_conn', 0, 1, 1).
python_method('TaskStore', '_init', 0, 3, 2).
python_method('TaskStore', 'create_task', 0, 6, 8).
python_method('TaskStore', 'get_task', 1, 2, 4).
python_method('TaskStore', 'list_open', 1, 3, 6).
python_method('TaskStore', 'claim', 2, 3, 5).
python_method('TaskStore', 'resolve', 1, 5, 6).
python_method('TaskStore', 'cancel', 2, 3, 5).
python_method('TaskStore', 'append_event', 0, 1, 4).
python_method('TaskStore', 'events_since', 2, 3, 5).
python_method('TaskStore', 'latest_seq', 1, 3, 4).
python_method('TaskStore', '_row_to_task', 1, 10, 2).
python_class('urirun_connector_human/surface.py', 'Handler').
python_method('Handler', '_send', 3, 1, 6).
python_method('Handler', '_json', 2, 1, 3).
python_method('Handler', 'log_message', 0, 1, 0).
python_method('Handler', 'do_GET', 0, 18, 22).
python_method('Handler', 'do_POST', 0, 12, 14).

% ── Dependencies ─────────────────────────────────────────
project_dependency('qrcode>=8.0', 'requirements.txt').
project_dependency('pillow>=10.0', 'requirements.txt').

% ── Makefile Targets ─────────────────────────────────────

% ── Taskfile Tasks ───────────────────────────────────────

% ── Environment Variables ────────────────────────────────

% ── TestQL Scenarios ─────────────────────────────────────
testql_scenario('generated-cli-tests.testql.toon.yaml', 'cli').

% ── Semantic Facts from SUMD.md ──────────────────────────
sumd_declared_file('app.doql.less', 'doql').
sumd_declared_file('testql-scenarios/generated-cli-tests.testql.toon.yaml', 'testql').
sumd_declared_file('project/map.toon.yaml', 'analysis').
sumd_declared_file('project/logic.pl', 'analysis').
sumd_declared_file('project/calls.toon.yaml', 'analysis').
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

## Intent

human:// connector for urirun — turns human-in-the-loop tasks into first-class URI steps
