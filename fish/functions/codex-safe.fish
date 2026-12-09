function codex-safe -a profile --description 'Safe Codex'
    set -q profile[1]; or set profile "default-local"
    set -l codex_bin /usr/local/lib/node_modules/@openai/codex/node_modules/@openai/codex-linux-x64/vendor/x86_64-unknown-linux-musl/bin/codex
    set -l nono nono run --allow-cwd \
        --profile codex \
        --extends $profile
    set -l codex $codex_bin \
        --no-daemon \
        --sandbox danger-full-access \
        --ask-for-approval on-request

    set -l codex_args
    for arg in $argv[2..]
        if string match -q -- '--add-dir=*' "$arg"
            set -l dir (string replace -- '--add-dir=' '' "$arg")
            set -a nono --allow "$dir"
        else
            set -a codex_args "$arg"
        end
    end

    HERDR_AGENT=codex $nono -- $codex $codex_args
end
