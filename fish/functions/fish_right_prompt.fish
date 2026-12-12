function fish_right_prompt
    set -l configs (string split -n : -- "$KUBECONFIG")
    set -q configs[1]; or set configs ~/.kube/config
    set -l files (path resolve -- $configs | path filter -f)
    set -l kube
    if set -q files[1]; and command -sq kubectl
        set -l key (string join : -- $files (path mtime -- $files))
        if test "$key" != "$__prompt_kube_key"
            set -g __prompt_kube (command kubectl config view --minify -o 'jsonpath={.current-context}{"\n"}{.contexts[0].context.namespace}' 2>/dev/null)
            or set -e __prompt_kube
            set -e __prompt_kube_key
            # Fish reports seconds, so don't cache a file still being edited this second.
            if set -q __prompt_kube[1]; and not contains -- 0 (path mtime -R -- $files)
                set -g __prompt_kube_key $key
            end
        end
        if test -n "$__prompt_kube[1]"
            set -l namespace $__prompt_kube[2]
            test -n "$namespace"; or set namespace default
            set kube "$__prompt_kube[1]/$namespace"
        end
    else
        set -e __prompt_kube_key
    end

    set -l profile $AWS_PROFILE
    test -n "$profile"; or set profile $AWS_DEFAULT_PROFILE
    set -l region $AWS_REGION
    test -n "$region"; or set region $AWS_DEFAULT_REGION
    set -l aws (string join -n / -- "$profile" "$region" | string collect)

    set -l prod '(?i)(^|[^a-z0-9])(prod(uction)?|prd)([^a-z0-9]|$)'
    if test -n "$kube"
        set_color cyan
        string match -rq -- $prod "$kube"; and set_color --bold red
        printf '☸ %s' (string replace -ra '[[:cntrl:]]' '' -- "$kube")
        set_color normal
    end
    if test -n "$aws"
        test -z "$kube"; or printf '  '
        set_color yellow
        string match -rq -- $prod "$profile"; and set_color --bold red
        printf '☁ %s' (string replace -ra '[[:cntrl:]]' '' -- "$aws")
        set_color normal
    end
end
