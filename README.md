# Auto Certificate
Automatically generates a https certificate, compatible only with [duck dns](https://www.duckdns.org/), requires [cerbot](https://wiki.archlinux.org/title/Certbot)

### Using
- Clone this repository
- Add the full domain in ``domain.txt`` -> ``mydomain.duckdns.org``
- Add your token, can be found on domain list -> ``123-123-123``
- Add your email in ``email.txt`` -> ``test@test.com``
- Execute the script ``./generate_certificate.sh`` will automatically generate the certificate on ``/etc/letsencrypt/live/mydomain.duckdns.org/*``
- Now make a script to eventually call the ``./renew_certificate.sh`` to automatically renew the certificate
- Now with the certificate you can fully host a HTTPS server!