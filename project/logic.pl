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

