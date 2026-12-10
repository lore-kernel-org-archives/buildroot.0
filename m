Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E201606A334
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 14:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UZ8NiWD2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 553C481F66;
	Thu, 10 Dec 2026 14:03:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MLXY-9fw6zt1; Thu, 10 Dec 2026 14:03:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9556081E4D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911404;
	b=dXO3y7TeoaoU9Yuor6uSWd5CfdmdhfvK/PErP1JUCcFUE22yIKsctzeTFYVzG6JcF3nv
	 +zWxSQnZeL3Sh1f6yDflkHNpV4FwaojO0hoXslI8u3AxP4+dnYZC4lg+QKSKmCOpCJa2F
	 BXI+e8jeYxzyRMwXZp5lP3GSJmyiYV1mAiV2hQFidqyEZbO8ivkTY/248KItPKJ4B1a+/
	 S5Teoq4u6gyWP10X7XxJXrP8oOHuRbijlmC5iSjo+iyokOyU3TixaskWSjTq4Ks8/iFMK
	 17uXQ09U/hhthl9kv3QYoEPRqKIiwCvdlCeA1MWXGMYkw0cMS2mZmE+0NI8B6bsPlvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911404;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Mime-Version:Date:Message-Id:Cc:To:X-Mailer:
	 References:In-Reply-To:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Errors-To:Sender;
	bh=O1TNVIYmiKQkhWCqaOoStfHfvja3+ugTC8/412Qiz1M=;
	b=rVNRcHYiUmu/7Ro2ZBsV8TM8psTxNbJMVkw4/9b6Bs7w6wE+PqA6a5ExANIawsWSM7Af
	 TrEfrqc+uEzNKq3mYZVLZV7+KCxyQEZppQaRrt4lCXWAHeQKq2fmx6JPObhtQB55buV/m
	 2NX0L3cTKjaAy5w+Y8BAVfb9mZG/U07r0KMUZDVE2p/poZZ2Kwse8EKAZXG9PP47Or9fK
	 ZQZAX9PpRAQthOPrSspkKfsttC8JIuqe79/++giOwenctxJQ5nc9V7atqpX5/prh8VTam
	 3yqB592jnXlVCYRMoDqyXUrMkFPOv5L9UziFWMpcHbaBMxmrnV3x6Yp2fI6PzijrXVw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796911404;
	bh=O1TNVIYmiKQkhWCqaOoStfHfvja3+ugTC8/412Qiz1M=;
	h=Date:Cc:To:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UZ8NiWD23abbE8qqyPhzQoB8Rq5lAJsnqE/GheYCaYV/pATv0aqlQPk1KDNU2U6Ss
	 69AUU3CPZDbrg/nvYiVmdk+Nlq6tBG8Spz7UIA54R5GwrGD8fR6rMf8wqtooEuV0GH
	 CUcCHf8CLZv00lMi5LF+VaEH4B1u064kJe24Yg8mWJTN3b5TSpiWeRr6cItlT2YxaF
	 0IFZ1boJfAlXLdEm2TMiFPcmJT2UiYFF2a+w+hSXTzbSWPBbH1mx3MttAgEusNSm2X
	 7ZLwieBdv3WAHS67s0yHFMwYI0+jbISnkN+ZrowKsHXlpZhmLN0Wc/dXBFe/10/xpZ
	 WDYLFP5nFhvig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9556081E4D;
	Thu, 10 Dec 2026 14:03:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8EEFD478
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:03:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8C39140646
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:03:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d9z-bKJl2fDj for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 14:03:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8782D40645
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.bonnefille@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8782D40645
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:03:19 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 2FD51C08CBF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:03:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A246F604ED;
 Thu, 10 Dec 2026 14:03:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 27D4611ED124B; Thu, 10 Dec 2026 15:03:13 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Thu, 10 Dec 2026 15:03:08 +0100
Message-Id: <DNH3XBOMDOKE.3BATYVDQE96A6@bootlin.com>
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, "Eric Le Bihan"
 <eric.le.bihan.dev@free.fr>, "Fiona Klute" <fiona.klute@gmx.de>, "Thomas
 Bonnefille" <thomas.bonnefille@bootlin.com>
To: "Bastien Curutchet" <bastien.curutchet@bootlin.com>,
 <buildroot@buildroot.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261210-rasdaemon-bump-v2-1-95c1f3b72fed@bootlin.com>
In-Reply-To: <20261210-rasdaemon-bump-v2-1-95c1f3b72fed@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/rasdaemon: bump version to 1.0.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Bonnefille via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Content-Type: multipart/mixed; boundary="===============8134240276545289540=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8134240276545289540==
Content-Type: multipart/signed;
 boundary=52d4e40abaaee85eef713d0a350f1bc4162c06f98e3faac7e650dc320af4;
 micalg=pgp-sha512; protocol="application/pgp-signature"

--52d4e40abaaee85eef713d0a350f1bc4162c06f98e3faac7e650dc320af4
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hello,

On Thu Dec 10, 2026 at 1:50 PM CET, Bastien Curutchet wrote:
> A new release is available, in it:
> ...
> - remove the SQLite fix patch.

You forgot to remove the SQLite patch in your commit so the build fails
with :
```
Applying 0001-rasdaemon-fix-build-when-sqlite-isn-t-enabled.patch using pat=
ch:=20
can't find file to patch at input line 27
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
...
```

> - add LIBSTDCPP dependency in the Config.in
> - add a patch to fix uClibc build failures
>
> Signed-off-by: Bastien Curutchet <bastien.curutchet@bootlin.com>
> ---
> Changes in v2:
> - Fix error message in startup script.
> - Link to v1: https://lore.kernel.org/r/20261209-rasdaemon-bump-v1-1-6f06=
1458a337@bootlin.com
> ---
>  ...01-events-signal-fix-build-with-uClibc-ng.patch | 61 ++++++++++++++++=
++++++
>  package/rasdaemon/Config.in                        |  1 +
>  package/rasdaemon/S95rasdaemon                     |  4 +-
>  package/rasdaemon/rasdaemon.hash                   |  2 +-
>  package/rasdaemon/rasdaemon.mk                     | 17 +++---
>  5 files changed, 73 insertions(+), 12 deletions(-)
>
> diff --git a/package/rasdaemon/0001-events-signal-fix-build-with-uClibc-n=
g.patch b/package/rasdaemon/0001-events-signal-fix-build-with-uClibc-ng.pat=
ch
> new file mode 100644
> index 0000000000..8aefe573ea
> --- /dev/null
> +++ b/package/rasdaemon/0001-events-signal-fix-build-with-uClibc-ng.patch
> @@ -0,0 +1,61 @@
> +From 0a1bf833a26dc8d33be6d239b5facc976fabf450 Mon Sep 17 00:00:00 2001
> +From: Bastien Curutchet <bastien.curutchet@bootlin.com>
> +Date: Wed, 9 Dec 2026 11:58:56 +0100
> +Subject: [PATCH] events: signal: fix build with uClibc-ng
> +MIME-Version: 1.0
> +Content-Type: text/plain; charset=3DUTF-8
> +Content-Transfer-Encoding: 8bit
> +
> +Build with uClibc toolchains fail with the following errors because the =
uClibc
> +doesn't expose BUS_MCEERR_AR and BUS_MCEERR_AO in signal.h:
> +  ../events/ras-signal-handler.c:74:10: error: =E2=80=98BUS_MCEERR_AR=E2=
=80=99 undeclared here (not in a function)
> +     74 |         [BUS_MCEERR_AR] =3D "Hardware memory error consumed: a=
ction required",
> +        |          ^~~~~~~~~~~~~
> +  ../events/ras-signal-handler.c:74:10: error: array index in initialize=
r not of integer type
> +  ../events/ras-signal-handler.c:74:10: note: (near initialization for =
=E2=80=98signal_msg=E2=80=99)
> +  ../events/ras-signal-handler.c:75:10: error: =E2=80=98BUS_MCEERR_AO=E2=
=80=99 undeclared here (not in a function)
> +     75 |         [BUS_MCEERR_AO] =3D "Hardware memory error detected in=
 process but not consumed: action optional",
> +        |          ^~~~~~~~~~~~~
> +  ../events/ras-signal-handler.c:75:10: error: array index in initialize=
r not of integer type
> +  ../events/ras-signal-handler.c:75:10: note: (near initialization for =
=E2=80=98signal_msg=E2=80=99)
> +  ../events/ras-signal-handler.c:82:10: error: array index in initialize=
r not of integer type
> +     82 |         [BUS_MCEERR_AR] =3D "BUS_MCEERR_AR",
> +        |          ^~~~~~~~~~~~~
> +  ../events/ras-signal-handler.c:82:10: note: (near initialization for =
=E2=80=98errcode_str=E2=80=99)
> +  ../events/ras-signal-handler.c:83:10: error: array index in initialize=
r not of integer type
> +     83 |         [BUS_MCEERR_AO] =3D "BUS_MCEERR_AO",
> +        |          ^~~~~~~~~~~~~
> +  ../events/ras-signal-handler.c:83:10: note: (near initialization for =
=E2=80=98errcode_str=E2=80=99)
> +
> +Define BUS_MCEERR_AR and BUS_MCEERR_AO when they aren't already defined
> +by the C-library to fix this issue. It's safe to do this because these
> +values come from the stable Linux UAPI header siginfo.h.
> +
> +Signed-off-by: Bastien Curutchet <bastien.curutchet@bootlin.com>
> +Upstream: https://github.com/mchehab/rasdaemon/pull/285
> +---
> + events/ras-signal-handler.c | 8 ++++++++
> + 1 file changed, 8 insertions(+)
> +
> +diff --git a/events/ras-signal-handler.c b/events/ras-signal-handler.c
> +index 5693bcf..7876e68 100644
> +--- a/events/ras-signal-handler.c
> ++++ b/events/ras-signal-handler.c
> +@@ -67,6 +67,14 @@ enum {
> + 	TRACE_SIGNAL_LOSE_INFO,
> + };
> +=20
> ++#ifndef BUS_MCEERR_AR
> ++#define BUS_MCEERR_AR 4
> ++#endif
> ++
> ++#ifndef BUS_MCEERR_AO
> ++#define BUS_MCEERR_AO 5
> ++#endif
> ++
> + static char *signal_msg[] =3D {
> + 	[BUS_ADRALN] =3D "invalid address alignment",
> + 	[BUS_ADRERR] =3D "non-existent address",
> +--=20
> +2.56.1
> +
> diff --git a/package/rasdaemon/Config.in b/package/rasdaemon/Config.in
> index 5e66bb55f7..6227366f73 100644
> --- a/package/rasdaemon/Config.in
> +++ b/package/rasdaemon/Config.in
> @@ -2,6 +2,7 @@ config BR2_PACKAGE_RASDAEMON
>  	bool "rasdaemon"
>  	depends on !BR2_STATIC_LIBS # libtraceevent
>  	depends on BR2_TOOLCHAIN_HAS_THREADS
> +	depends on BR2_INSTALL_LIBSTDCPP
>  	select BR2_PACKAGE_LIBTRACEEVENT
>  	select BR2_PACKAGE_ARGP_STANDALONE if !BR2_TOOLCHAIN_USES_GLIBC
>  	help
> diff --git a/package/rasdaemon/S95rasdaemon b/package/rasdaemon/S95rasdae=
mon
> index 390ff9c902..afde1bfead 100644
> --- a/package/rasdaemon/S95rasdaemon
> +++ b/package/rasdaemon/S95rasdaemon
> @@ -10,8 +10,8 @@ PIDFILE=3D"/var/run/$DAEMON.pid"
>  start() {
>  	printf "Starting %s: " "$DAEMON"
> =20
> -	if ! grep -q debugfs /proc/mounts ; then
> -		echo "FAIL : debugfs is missing"
> +	if ! grep -q tracefs /proc/mounts ; then
> +		echo "FAIL: tracefs is missing"
>  		return 1
>  	fi
> =20
> diff --git a/package/rasdaemon/rasdaemon.hash b/package/rasdaemon/rasdaem=
on.hash
> index e1b600a489..5c9cacf2a6 100644
> --- a/package/rasdaemon/rasdaemon.hash
> +++ b/package/rasdaemon/rasdaemon.hash
> @@ -1,3 +1,3 @@
>  # Locally calculated
> -sha256  7e12459f9477036491ac2b1e4c07cc3e8efea6dcd30525a263ab1f83910b773a=
  rasdaemon-0.8.4.tar.gz
> +sha256  5c6c0c5439e4273f16493dd8c9bda67393735a353a45faa402fc28f7f3dc5081=
  rasdaemon-1.0.1.tar.gz
>  sha256  39bc367cd7cd291d217447632b28a74be414a52b142b1875ac8789184aeca7b2=
  COPYING
> diff --git a/package/rasdaemon/rasdaemon.mk b/package/rasdaemon/rasdaemon=
.mk
> index a6f53a7b6a..d2801efa4d 100644
> --- a/package/rasdaemon/rasdaemon.mk
> +++ b/package/rasdaemon/rasdaemon.mk
> @@ -4,32 +4,31 @@
>  #
>  ########################################################################=
########
> =20
> -RASDAEMON_VERSION =3D 0.8.4
> +RASDAEMON_VERSION =3D 1.0.1
>  RASDAEMON_SITE =3D $(call github,mchehab,rasdaemon,v$(RASDAEMON_VERSION)=
)
>  RASDAEMON_LICENSE =3D GPL-2.0+
>  RASDAEMON_LICENSE_FILES =3D COPYING
> -RASDAEMON_AUTORECONF =3D YES
> =20
>  RASDAEMON_DEPENDENCIES =3D libtraceevent
>  # rasdaemon uses argp.h which is not provided by uclibc or musl by defau=
lt.
>  # Use the argp-standalone package to provide this.
>  ifeq ($(BR2_PACKAGE_ARGP_STANDALONE),y)
> -RASDAEMON_DEPENDENCIES +=3D argp-standalone
> -RASDAEMON_CONF_ENV +=3D LIBS=3D"-largp"
> +RASDAEMON_DEPENDENCIES +=3D argp-standalone $(TARGET_NLS_DEPENDENCIES)
> +RASDAEMON_LDFLAGS +=3D -largp $(TARGET_NLS_LIBS)
>  endif
> =20
>  ifeq ($(BR2_PACKAGE_SQLITE),y)
> -RASDAEMON_CONF_OPTS +=3D --enable-sqlite3
> +RASDAEMON_CONF_OPTS +=3D -Dsqlite3=3Denabled
>  RASDAEMON_DEPENDENCIES +=3D sqlite
>  else
> -RASDAEMON_CONF_OPTS +=3D --disable-sqlite3
> +RASDAEMON_CONF_OPTS +=3D -Dsqlite3=3Ddisabled
>  endif
> =20
>  ifeq ($(BR2_PACKAGE_RASDAEMON_AER),y)
>  RASDAEMON_DEPENDENCIES +=3D pciutils
> -RASDAEMON_CONF_OPTS +=3D --enable-aer
> +RASDAEMON_CONF_OPTS +=3D -Daer=3Denabled
>  else
> -RASDAEMON_CONF_OPTS +=3D --disable-aer
> +RASDAEMON_CONF_OPTS +=3D -Daer=3Ddisabled
>  endif
> =20
>  define RASDAEMON_INSTALL_INIT_SYSV
> @@ -37,4 +36,4 @@ define RASDAEMON_INSTALL_INIT_SYSV
>  		$(TARGET_DIR)/etc/init.d/S95rasdaemon
>  endef
> =20
> -$(eval $(autotools-package))
> +$(eval $(meson-package))
>
> ---
> base-commit: 5a136f4b7b7fed03c703d277b3700fb44eb127e0
> change-id: 20261204-rasdaemon-bump-9c5b7e4e7268
>
Best regards,
Thomas Bonnefille

--52d4e40abaaee85eef713d0a350f1bc4162c06f98e3faac7e650dc320af4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTQT2V0EKPIM2RnVpHcsfBJI7PEOgUCaxqxHAAKCRDcsfBJI7PE
OsnyAQCMC+mrKGz6x/K41jAmvbW7dHd7PUDU/cKy8iGNayPacAD/ckG2QdBtL3Xq
tvmf8zwgYQHTc0H6SUegLKwI6iBIuAw=
=nZzB
-----END PGP SIGNATURE-----

--52d4e40abaaee85eef713d0a350f1bc4162c06f98e3faac7e650dc320af4--

--===============8134240276545289540==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============8134240276545289540==--
