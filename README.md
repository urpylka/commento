### Maintained image for MyWorld

This repository is [urpylka/commento](https://github.com/urpylka/commento), a fork of
[the original Commento](https://github.com/adtac/commento). It is **not Commento++**.
Our application code and SQL migrations remain unchanged; `github.com/lib/pq`
is pinned to `v1.12.3` for SCRAM-SHA-256 authentication with PostgreSQL 18.
The Go builder uses `1.27.2` to compile this dependency. Other legacy dependencies
and frontend tooling have not been modernized by this change.

This repository owns the application source, dependency checksums and Dockerfile.
Production configuration, credentials and Kubernetes manifests belong in the
infrastructure repository (with encrypted credentials), not in this public repository.

Build and publish after logging in to your registry:

```sh
./build.sh
# Or publish to another registry:
COMMENTO_IMAGE=192.168.206.55:5000/urpylka/commento ./build.sh
```

Images use `sha-<full Git commit>` tags and OCI source/revision labels. Deploy by
image digest after validation. The default destination is `ghcr.io/urpylka/commento`;
`latest` is never overwritten. `frontend/yarn.lock` and `api/go.sum` pin dependencies.
The build still uses the original frontend/runtime base images; this is a focused
database-driver update, not a full security refresh of the application.

GitHub Actions also saves a `commento-image-<commit>` artifact containing a
Docker image archive for deployment. Download it with `gh run download`, then
load it with `docker load` and push it to your registry. CI artifacts expire
after seven days; the registry remains the durable image store.

The backend test suite clears the database supplied in `COMMENTO_POSTGRES`.
Run it only against a dedicated disposable test database, never production:

```sh
cd api
COMMENTO_POSTGRES='postgres://test:test@localhost/commento_test?sslmode=disable' go test -count=1 ./...
```

---

### Commento

##### [Homepage](https://commento.io) &nbsp;&ndash;&nbsp; [Demo](https://demo.commento.io) &nbsp;&ndash;&nbsp; [Documentation](https://docs.commento.io) &nbsp;&ndash;&nbsp; [Contributing](https://docs.commento.io/contributing/) &nbsp;&ndash;&nbsp; [#commento on Freenode](http://webchat.freenode.net/?channels=%23commento)

Commento is a platform that you can embed in your website to allow your readers to add comments. It's reasonably fast lightweight. Supports markdown, import from Disqus, voting, automated spam detection, moderation tools, sticky comments, thread locking, OAuth login, single sign-on, and email notifications.

###### How is this different from Disqus, Facebook Comments, and the rest?

Most other products in this space do not respect your privacy; showing ads is their primary business model and that nearly always comes at the users' cost. Commento has no ads; you're the customer, not the product. While Commento is [free software](https://www.gnu.org/philosophy/free-sw.en.html), in order to keep the service sustainable, the [hosted cloud version](https://commento.io) is not offered free of cost. Commento is also orders of magnitude lighter than alternatives.

###### Why should I care about my readers' privacy?

For starters, your readers value their privacy. Not caring about them is disrespectful and you will end up alienating your audience; they won't come back. Disqus still isn't GDPR-compliant (according to their <a href="https://help.disqus.com/terms-and-policies/privacy-faq" title="At the time of writing (28 December 2018)" rel="nofollow">privacy policy</a>). Disqus adds megabytes to your page size; what happens when a random third-party script that is injected into your website turns malicious?

#### Installation

Read the [documentation to get started](https://docs.commento.io/installation/).

#### Contributing

If this is your first contribution to Commento, please go through the [contribution guidelines](https://docs.commento.io/contributing/) before you begin. If you have any questions, join [#commento on Freenode](http://webchat.freenode.net/?channels=%23commento).
