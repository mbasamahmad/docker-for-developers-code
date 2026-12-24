# syntax=docker/dockerfile:1
FROM debian:13-slim
# The secret is mounted only for this RUN step and is never written to a layer.
RUN --mount=type=secret,id=release_token,env=RELEASE_TOKEN \
    test -n "$RELEASE_TOKEN" \
 && echo "Token received (${#RELEASE_TOKEN} characters); it will not be stored in the image."
CMD ["echo", "Build finished without leaking the token."]
