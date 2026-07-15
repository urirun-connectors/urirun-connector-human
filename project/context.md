# System Architecture Analysis
<!-- generated in 0.00s -->

## Overview

- **Project**: /home/tom/github/if-uri/human-connector
- **Primary Language**: python
- **Languages**: python: 11, txt: 2, shell: 2, json: 2, toml: 1
- **Analysis Mode**: static
- **Total Functions**: 84
- **Total Classes**: 4
- **Modules**: 18
- **Entry Points**: 52

## Architecture by Module

### urirun_connector_human.store
- **Functions**: 15
- **Classes**: 1
- **File**: `store.py`

### demo._shim
- **Functions**: 14
- **Classes**: 1
- **File**: `_shim.py`

### urirun_connector_human.episode
- **Functions**: 12
- **Classes**: 1
- **File**: `episode.py`

### urirun_connector_human.handlers
- **Functions**: 9
- **File**: `handlers.py`

### urirun_connector_human.surface
- **Functions**: 8
- **Classes**: 1
- **File**: `surface.py`

### urirun_connector_human.urirun_bridge
- **Functions**: 7
- **File**: `urirun_bridge.py`

### demo.demo
- **Functions**: 6
- **File**: `demo.py`

### urirun_connector_human._env
- **Functions**: 6
- **File**: `_env.py`

### urirun_connector_human.connector
- **Functions**: 4
- **File**: `connector.py`

### urirun_connector_human._envelope
- **Functions**: 3
- **File**: `_envelope.py`

## Key Entry Points

Main execution flows into the system:

### urirun_connector_human.surface.Handler.do_GET
- **Calls**: urlparse, parse_qs, u.path.startswith, self._send, q.get, PAGE.encode, self._json, STORE.list_open

### demo._shim.run_flow
- **Calls**: print, memory.known_good_episode, print, memory.remember_episode, print, urirun_connector_human.episode.intent_signature, urirun_connector_human.episode.environment_fingerprint, dict

### urirun_connector_human.handlers.satisfy_precondition
> Acquire a per-environment human grant.

Honest reuse rule:
  - env fingerprint matches known-good  → SATISFIED, recalled (human skipped)
  - pending g
- **Calls**: urirun_connector_human.handlers._node_of, urirun_connector_human.episode.environment_fingerprint, memory.drift, payload.get, urirun_connector_human._envelope.ok, payload.get, need.get, payload.get

### urirun_connector_human.handlers.poll_task
> Read a task's current state. Terminal states carry the proof + inverse.
- **Calls**: store.get_task, urirun_connector_human._envelope.fail, payload.get, payload.get, urirun_connector_human._envelope.fail, urirun_connector_human._envelope.fail, task.get, urirun_connector_human._envelope.ok

### urirun_connector_human.handlers.resolve_task
> A person submits the outcome of a task.
- **Calls**: store.get_task, payload.get, payload.get, task.get, task.get, payload.get, payload.get, store.resolve

### urirun_connector_human.surface.Handler.do_POST
- **Calls**: urlparse, int, self._json, self.headers.get, self.rfile.read, json.loads, payload.pop, handlers.resolve_task

### urirun_connector_human.handlers.request_task
> Post a unit of human work and return immediately as *pending*.

Supports three interaction modes via the task kind:
  - action/safety/judgement/grant 
- **Calls**: urirun_connector_human.handlers._node_of, payload.get, urirun_connector_human.handlers._infer_kind, payload.get, payload.get, payload.get, payload.get, store.create_task

### urirun_connector_human._env._load_dotenv
- **Calls**: candidate.exists, Path.cwd, None.splitlines, line.strip, line.partition, key.strip, None.strip, None.resolve

### urirun_connector_human.surface.serve
- **Calls**: ThreadingHTTPServer, urirun_connector_human._env.get_lan_url, print, print, print, print, print, urirun_connector_human.surface._print_qr

### demo._shim.EventBus.step
- **Calls**: self.drain, SCHEME_ICON.get, result.get, print, result.get, uri.split, result.get, result.get

### urirun_connector_human.store.TaskStore.create_task
- **Calls**: urirun_connector_human.store._new_id, urirun_connector_human.store._now, self.append_event, self.get_task, isinstance, json.dumps, self._conn, c.execute

### demo._shim.start_auto_worker
- **Calls**: threading.Thread, th.start, threading.Event, stop.is_set, store.list_open, stop.wait, time.sleep, store.resolve

### demo.demo.main
- **Calls**: argparse.ArgumentParser, ap.add_argument, ap.add_argument, ap.add_argument, ap.parse_args, demo.demo.run_serve, demo.demo.run_fail_last, demo.demo.run_default

### urirun_connector_human.handlers.claim_task
> Reserve a task for a specific worker (prevents double-take in multi-worker queues).
- **Calls**: payload.get, store.claim, urirun_connector_human._envelope.ok, payload.get, payload.get, urirun_connector_human._envelope.fail, urirun_connector_human._envelope.fail, urirun_connector_human._envelope.fail

### urirun_connector_human.surface.Handler._send
- **Calls**: self.send_response, self.send_header, self.send_header, self.send_header, self.end_headers, self.wfile.write, str, len

### urirun_connector_human.handlers.cancel_task
- **Calls**: store.cancel, urirun_connector_human._envelope.ok, payload.get, payload.get, urirun_connector_human._envelope.fail, urirun_connector_human._envelope.fail, payload.get

### urirun_connector_human.store.TaskStore.list_open
- **Calls**: list, args.append, self._conn, None.fetchall, self._row_to_task, c.execute

### urirun_connector_human.store.TaskStore.resolve
- **Calls**: self.get_task, self._conn, c.execute, self.append_event, json.dumps, urirun_connector_human.store._now

### urirun_connector_human.store.TaskStore._row_to_task
- **Calls**: row.keys, json.loads, json.loads, json.loads, json.loads, json.loads

### demo._shim.EventBus.drain
- **Calls**: self.store.events_since, print, d.get, d.get, d.get

### urirun_connector_human.store.TaskStore.claim
- **Calls**: self.get_task, self._conn, c.execute, self.append_event, urirun_connector_human.store._now

### urirun_connector_human.store.TaskStore.cancel
- **Calls**: self.get_task, self._conn, c.execute, self.append_event, urirun_connector_human.store._now

### urirun_connector_human.store.TaskStore.events_since
- **Calls**: args.append, self._conn, None.fetchall, json.loads, c.execute

### urirun_connector_human.connector.build_connector
> Return a `urirun.Connector` if urirun is importable, else None.

NOTE: the exact decorator names on `Connector` (`.command` / `.handler`) may
differ a
- **Calls**: Connector, ROUTES.items, getattr, getattr, register

### urirun_connector_human.store.TaskStore._init
- **Calls**: self._conn, c.execute, c.execute, c.execute

### urirun_connector_human.store.TaskStore.get_task
- **Calls**: self._conn, None.fetchone, self._row_to_task, c.execute

### urirun_connector_human.store.TaskStore.append_event
- **Calls**: self._conn, c.execute, urirun_connector_human.store._now, json.dumps

### urirun_connector_human.store.TaskStore.latest_seq
- **Calls**: args.append, self._conn, None.fetchone, c.execute

### urirun_connector_human.store.TaskStore.__init__
- **Calls**: Path, self.path.parent.mkdir, self._init

### urirun_connector_human.surface.Handler._json
- **Calls**: self._send, None.encode, json.dumps

## Process Flows

Key execution flows identified:

### Flow 1: do_GET
```
do_GET [urirun_connector_human.surface.Handler]
```

### Flow 2: run_flow
```
run_flow [demo._shim]
```

### Flow 3: satisfy_precondition
```
satisfy_precondition [urirun_connector_human.handlers]
  └─> _node_of
  └─ →> environment_fingerprint
      └─> _sha
  └─ →> ok
```

### Flow 4: poll_task
```
poll_task [urirun_connector_human.handlers]
  └─ →> fail
  └─ →> fail
```

### Flow 5: resolve_task
```
resolve_task [urirun_connector_human.handlers]
```

### Flow 6: do_POST
```
do_POST [urirun_connector_human.surface.Handler]
```

### Flow 7: request_task
```
request_task [urirun_connector_human.handlers]
  └─> _node_of
  └─> _infer_kind
```

### Flow 8: _load_dotenv
```
_load_dotenv [urirun_connector_human._env]
```

### Flow 9: serve
```
serve [urirun_connector_human.surface]
  └─ →> get_lan_url
      └─> get_port
      └─> get_lan_ip
```

### Flow 10: step
```
step [demo._shim.EventBus]
```

## Key Classes

### urirun_connector_human.store.TaskStore
- **Methods**: 13
- **Key Methods**: urirun_connector_human.store.TaskStore.__init__, urirun_connector_human.store.TaskStore._conn, urirun_connector_human.store.TaskStore._init, urirun_connector_human.store.TaskStore.create_task, urirun_connector_human.store.TaskStore.get_task, urirun_connector_human.store.TaskStore.list_open, urirun_connector_human.store.TaskStore.claim, urirun_connector_human.store.TaskStore.resolve, urirun_connector_human.store.TaskStore.cancel, urirun_connector_human.store.TaskStore.append_event

### urirun_connector_human.episode.TwinMemory
- **Methods**: 9
- **Key Methods**: urirun_connector_human.episode.TwinMemory.__init__, urirun_connector_human.episode.TwinMemory._load, urirun_connector_human.episode.TwinMemory._flush, urirun_connector_human.episode.TwinMemory.remember_episode, urirun_connector_human.episode.TwinMemory.known_good_episode, urirun_connector_human.episode.TwinMemory.remember_proof, urirun_connector_human.episode.TwinMemory.recall_proof, urirun_connector_human.episode.TwinMemory.drift, urirun_connector_human.episode.TwinMemory.forget

### urirun_connector_human.surface.Handler
- **Methods**: 5
- **Key Methods**: urirun_connector_human.surface.Handler._send, urirun_connector_human.surface.Handler._json, urirun_connector_human.surface.Handler.log_message, urirun_connector_human.surface.Handler.do_GET, urirun_connector_human.surface.Handler.do_POST
- **Inherits**: BaseHTTPRequestHandler

### demo._shim.EventBus
- **Methods**: 4
- **Key Methods**: demo._shim.EventBus.__init__, demo._shim.EventBus.drain, demo._shim.EventBus.step, demo._shim.EventBus.note

## Data Transformation Functions

Key functions that process and transform data:

## Behavioral Patterns

### state_machine_TaskStore
- **Type**: state_machine
- **Confidence**: 0.70
- **Functions**: urirun_connector_human.store.TaskStore.__init__, urirun_connector_human.store.TaskStore._conn, urirun_connector_human.store.TaskStore._init, urirun_connector_human.store.TaskStore.create_task, urirun_connector_human.store.TaskStore.get_task

### state_machine_Handler
- **Type**: state_machine
- **Confidence**: 0.70
- **Functions**: urirun_connector_human.surface.Handler._send, urirun_connector_human.surface.Handler._json, urirun_connector_human.surface.Handler.log_message, urirun_connector_human.surface.Handler.do_GET, urirun_connector_human.surface.Handler.do_POST

### state_machine_TwinMemory
- **Type**: state_machine
- **Confidence**: 0.70
- **Functions**: urirun_connector_human.episode.TwinMemory.__init__, urirun_connector_human.episode.TwinMemory._load, urirun_connector_human.episode.TwinMemory._flush, urirun_connector_human.episode.TwinMemory.remember_episode, urirun_connector_human.episode.TwinMemory.known_good_episode

## Public API Surface

Functions exposed as public API (no underscore prefix):

- `urirun_connector_human.surface.Handler.do_GET` - 41 calls
- `demo._shim.run_flow` - 30 calls
- `urirun_connector_human.handlers.satisfy_precondition` - 24 calls
- `urirun_connector_human.handlers.poll_task` - 23 calls
- `urirun_connector_human.handlers.resolve_task` - 23 calls
- `urirun_connector_human.surface.Handler.do_POST` - 20 calls
- `urirun_connector_human.handlers.request_task` - 17 calls
- `demo.demo.run_default` - 15 calls
- `urirun_connector_human.surface.serve` - 14 calls
- `demo._shim.EventBus.step` - 12 calls
- `demo.demo.run_fail_last` - 12 calls
- `urirun_connector_human.store.TaskStore.create_task` - 12 calls
- `demo._shim.start_auto_worker` - 11 calls
- `demo.demo.run_serve` - 10 calls
- `demo._shim.rollback` - 9 calls
- `demo.demo.main` - 9 calls
- `urirun_connector_human.handlers.claim_task` - 9 calls
- `urirun_connector_human.handlers.cancel_task` - 7 calls
- `urirun_connector_human.store.TaskStore.list_open` - 6 calls
- `urirun_connector_human.store.TaskStore.resolve` - 6 calls
- `demo._shim.dispatch` - 5 calls
- `demo._shim.EventBus.drain` - 5 calls
- `urirun_connector_human.store.TaskStore.claim` - 5 calls
- `urirun_connector_human.store.TaskStore.cancel` - 5 calls
- `urirun_connector_human.store.TaskStore.events_since` - 5 calls
- `urirun_connector_human.connector.build_connector` - 5 calls
- `urirun_connector_human._env.get_lan_ip` - 5 calls
- `demo._shim.await_resolution` - 4 calls
- `urirun_connector_human.store.TaskStore.get_task` - 4 calls
- `urirun_connector_human.store.TaskStore.append_event` - 4 calls
- `urirun_connector_human.store.TaskStore.latest_seq` - 4 calls
- `urirun_connector_human.episode.intent_signature` - 4 calls
- `demo.demo.reset_state` - 3 calls
- `demo.demo.start_surface` - 3 calls
- `urirun_connector_human.episode.environment_fingerprint` - 3 calls
- `urirun_connector_human.episode.TwinMemory.forget` - 3 calls
- `demo._shim.EventBus.note` - 2 calls
- `urirun_connector_human._envelope.verification` - 2 calls
- `urirun_connector_human.connector.resolve_handler` - 2 calls
- `urirun_connector_human.connector.local_dispatch` - 2 calls

## System Interactions

How components interact:

```mermaid
graph TD
    do_GET --> urlparse
    do_GET --> parse_qs
    do_GET --> startswith
    do_GET --> _send
    do_GET --> get
    run_flow --> print
    run_flow --> known_good_episode
    run_flow --> remember_episode
    satisfy_precondition --> _node_of
    satisfy_precondition --> environment_fingerpr
    satisfy_precondition --> drift
    satisfy_precondition --> get
    satisfy_precondition --> ok
    poll_task --> get_task
    poll_task --> fail
    poll_task --> get
    resolve_task --> get_task
    resolve_task --> get
    do_POST --> urlparse
    do_POST --> int
    do_POST --> _json
    do_POST --> get
    do_POST --> read
    request_task --> _node_of
    request_task --> get
    request_task --> _infer_kind
    _load_dotenv --> exists
    _load_dotenv --> cwd
    _load_dotenv --> splitlines
    _load_dotenv --> strip
```

## Reverse Engineering Guidelines

1. **Entry Points**: Start analysis from the entry points listed above
2. **Core Logic**: Focus on classes with many methods
3. **Data Flow**: Follow data transformation functions
4. **Process Flows**: Use the flow diagrams for execution paths
5. **API Surface**: Public API functions reveal the interface

## Context for LLM

Maintain the identified architectural patterns and public API surface when suggesting changes.