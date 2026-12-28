# openpgp-interop-test-docker

A docker image to run the openpgp interoperability test suite, with a few implementations pre installed.

# Test suite

The test suite is provided by openpgp.org: https://gitlab.com/openpgp.org/openpgp-interoperability-test-suite

It calls to each implementation using the SOP (stateless openpgp) interface.  

## Running

The test suite spawns a large number of threads. As in the upstream test suite,
the image sets `RUST_MIN_STACK=20971520`, and containers should be started with
a raised PID limit to avoid `failed to spawn thread: ... Resource temporarily unavailable`
errors:

```sh
docker run -it --pids-limit 2000000 --entrypoint /bin/bash openpgp-test-suite
```

When using the image as a GitHub Actions job container, pass the option via
`container.options`:

```yaml
container:
  image: ghcr.io/protonmail/openpgp-interop-test-docker:<tag>
  options: --pids-limit 2000000
```

## Preinstalled implementations

### sqop

SOP implementation with sequoia-openpgp as the backend.

https://gitlab.com/sequoia-pgp/sequoia-sop

https://gitlab.com/sequoia-pgp/sequoia

### gosop

SOP implementation with gopenpgp as the backend.

https://github.com/ProtonMail/gosop

https://github.com/ProtonMail/gopenpgp

### gpgme-sop

SOP implementation using gnupg as the backend, via gpgme.

https://gitlab.com/sequoia-pgp/gpgme-sop

https://gnupg.org/software/gpgme/index.html

https://gnupg.org/

### sop-openpgpjs

SOP implementation using openpgp.js as the backend.

https://github.com/openpgpjs/sop-openpgpjs

https://github.com/openpgpjs/openpgpjs

### rnp-sop

SOP implementations using RNP as the backend

https://gitlab.com/sequoia-pgp/rnp-sop

https://github.com/rnpgp/rnp

### rsop

SOP implementations using rpgp (via rpgpie) as the backend

https://codeberg.org/heiko/rsop

https://github.com/rpgp/rpgp
