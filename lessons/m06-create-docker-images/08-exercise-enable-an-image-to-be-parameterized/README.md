# Exercise: Enable an Image to Be Parameterized

**Module 6: Create Docker Images** · Lesson 8 · REFRESHED

*Let users of the slug image choose the length of the short code with an environment variable.*

**Run commands from:** `m06-create-images/05-slug-cli-param`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker build -t sniplink-slug:param .
docker run --rm sniplink-slug:param https://example.com
docker run --rm -e SLUG_LENGTH=4 sniplink-slug:param https://example.com
docker run --rm -e SLUG_LENGTH=12 sniplink-slug:param https://example.com
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
https://example.com -> 0d8VzSQ
https://example.com -> VzSQ
SLUG_LENGTH must be a whole number from 4 to 9
```
