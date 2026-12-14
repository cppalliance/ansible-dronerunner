#!/bin/bash

echo "Starting the runner"

docker run -d \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -e DRONE_RPC_PROTO="{{ dronerunner_drone_rpc_proto }}" \
  -e DRONE_RPC_HOST="{{ dronerunner_drone_rpc_host }}" \
  -e DRONE_RPC_SECRET="{{ dronerunner_drone_rpc_secret }}" \
  -e DRONE_RUNNER_CAPACITY="{{ dronerunner_drone_runner_capacity }}" \
  -e DRONE_RUNNER_NAME="{{ dronerunner_drone_runner_name }}" \
  -e DRONE_DEBUG="{{ dronerunner_drone_logs_debug }}" \
  -e DRONE_TRACE="{{ dronerunner_drone_logs_trace }}" \
  -e DRONE_AGENT_ARCH="{{ dronerunner_drone_agent_arch }}" \
{% if dronerunner_clone_image is defined %}
  -e DRONE_RUNNER_CLONE_IMAGE="{{ dronerunner_clone_image }}" \
{% endif %}
{% if dronerunner_environ %}
  -e DRONE_RUNNER_ENVIRON="{{ dronerunner_environ }}" \
{% endif %}
{% if dronerunner_memory_limit | default(0) | int > 0 %}
  -e DRONE_MEMORY_LIMIT="{{ dronerunner_memory_limit }}" \
{% if dronerunner_memory_swap_limit | default(0) | int > 0 %}
  -e DRONE_MEMORY_SWAP_LIMIT="{{ dronerunner_memory_swap_limit }}" \
{% endif %}
{% endif %}
{% if dronerunner_github_token is defined and dronerunner_github_mode in ['proxy', 'mirror'] %}
  -v {{ dronerunner_env_file }}:{{ dronerunner_env_file }}:ro \
  -e DRONE_RUNNER_ENV_FILE="{{ dronerunner_env_file }}" \
{% endif %}
  -e DRONE_RUNNER_LABELS="{{ dronerunner_labels }}" \
  -p 3000:3000 \
  --restart unless-stopped \
  --name runner \
  {{ dronerunner_docker_image }}
