#!/bin/bash
set -euo pipefail

main() {
    local commit="$1"
    cd /opt/jenkins-demo

    echo "更新前：$(git log -1 --oneline)"
    git fetch origin
    git checkout -q -f --detach "$commit"
    echo "更新後：$(git log -1 --oneline)"

    .venv/bin/pip install -q -r requirements.txt
    sudo -n systemctl restart jenkins-demo

    for i in {1..10}; do
        if curl -fsS http://127.0.0.1:5000/health; then
            echo "部署成功"
            return 0
        fi
        sleep 1
    done
    echo "健康檢查失敗"
    return 1
}

main "$@"
