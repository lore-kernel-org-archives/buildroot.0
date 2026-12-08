Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83106606A32F
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 22:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LzPYzLWF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=c0iB81Ka
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 59F6D60AEE;
	Tue,  8 Dec 2026 22:27:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id szVWu-5SDK8M; Tue,  8 Dec 2026 22:27:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7CE5760A8D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796768849;
	b=J0L/Fj0vc8mEn3J3+oApioewPAipbA9t5d9VxDfv8W16vJT5WgreRFtABcGDYlsb3b3B
	 ddnCTbNSe+g1gZZafvP7NJFWCrrmIfLYBOsD1e8uDB56/f0LN5c3ZePUYTPu1ywy3ZoGT
	 xP3izzQKxSWC4nOBYjmZ5f52tBWdLFxCBB4M6M2Dv+rD+bz9zs8nMskwXJ+F9gkCNsUFh
	 GAk40CCeTMmDuQcpAYx8iPTLDPqotl0AJZpCBVW0iVjwfTUkNYQwDbm+0HVAI8wb7a5wB
	 zIr42G7NAWZWr27iNnkvZpOc3WVUJfKaZwZPr7Wifk1H5T7raV6gJHXLEhN1aN+jWkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796768849;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=+/pcFof7/jfsnaxKKvNtrZ77RpWI4qd3lcep6rpGz+c=;
	b=B4Sn5JyauArzSDhVC2nJbp/aARUXB41T44FZt5ga8Somf8fmRGRnyttz6V3FLPhN8tGt
	 LFuDZ7pXmnDuainaGrMSItOSbUDvVuvwDSF45apcTyG9N0vcWwZjjhjgqyxcYdGVlKIqV
	 faZtO2/dYRl0BAhUtF5HWHE5MsPc8eVkTDrXUL3nPF5rGO7zF5GIKcKtJTYiQ94hIBfnS
	 bSjDtGOKkGs7k698wny4WMcdxDyfk2IoLGkWnPSr/vsmZ1syx3A+jKhuPNVbSFYilWhn8
	 RW+R57Pq8Hc63NB61EYE338fps3BWpfAbNxStMyk7zxay4GaRfeSqJ9wHE95bavgcQQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796768849;
	bh=+/pcFof7/jfsnaxKKvNtrZ77RpWI4qd3lcep6rpGz+c=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=LzPYzLWFPulNZ3NExJ3jbEdgIqKd+rkQVZseYBRDqPtr8iatrcKLifMkP9izzGmBO
	 AC2GjoT4XPYE+CRaDp+W3W4Be6b35k2tOHBy8sOmBgTZaa2IHISRPbSKAJhH6NJkJr
	 T8K2VQ509VYnIWr+0kD9E33JC5+aYtQbPlI3KqhFNHJinh4hkvURwHNFx4AyfyYwwz
	 GYYBtJtCl2shcs6Iw0O/E757ttjVv1yh9SA1qQod2jjkzO6jXmYBcsSj0fe4WyqlHI
	 JKY/5AvZZHcxzQCii5u9mqgXTm9EWk2He46dZteFlDUSdWOk5SPw90Ze6taEQ9cOC6
	 GVvBIKMAZ2eAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7CE5760A8D;
	Tue,  8 Dec 2026 22:27:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B625C25C
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 22:27:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9B856400E7
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 22:27:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9SiZLOtZeubu for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 22:27:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F141A4005E
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=c0iB81Ka
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F141A4005E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 22:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796768842;
 bh=TQk7jKXf8k+V5p9+1a0U8O2jtber6pCtZ6u6FvAHCkI=;
 h=From:To:Cc:Subject:Date:From;
 b=c0iB81KaYF5c2I4M+7od82ZRtI6Jd58bDKlsNZW/tdgl5Phg5rue0z92jCnMuV34Z
 X3swOlWGXp1qJsqQ/jiUh+Z01OpydCq/6UEkiFTtQNTBKHrzScK1cIV/mr2EopgZyO
 TBR0IyPmm1uxQUsXwM5ScMjB5OQspnrFr9Qa1V7IjB7NNSDb6r5WwbnjNKELgVvsJV
 IQeLiSGiP5WjuuRoiTlbLc7Vs1uPy0SWLsajLtmO2Pv7n6G943ELzk2yZKWRxr9roK
 GgNCy6vJlADNQ+8Sn9liGd1Hke/vzv5uHB4n+XC3h25cnyqsWxObEDyb3lAF/ekq3G
 X6qRCfd9HlM1g==
X-KAS-Sym: v3:f51bdf72230551df:LoNB+IfJLDRbYOTiVeIRSmmAyC0cc9bZ1VDVUfXdb9z6t
 tu8tVdjnOeY8/4GFsQayrbzA0p/ngr4dmt5UVempNxmhj2Gen42VU1nkceU0/1pUepdTUpIJFN6
 93GJvTj7yCsRT63g/YWE1S1eus0RVyQRdi45OxiPkvQnwyWmvXzYTT04YOzDybH07o/0lojJjtw
 0wwyFB/3quOBNpnoeUkt1bR09AF5LOLN6Ahd2VuxTgPNLGrhciIndOBes9t5fc+Jdjv8yX4n4Dy
 NGv+1pP8/T+9ou9mJl7yYoNysafOwORz/OTKTzOwC+0X9MLYQr/AM5LPTdLxEw02hEZxIyiQ==:
 ywUpO3a8qndm3kudckzSq8TAwR6cwpY1OnWn6E8SWOiMCTF00Xws4wuSac7ZcBdIrt5mJ5oNSBO
 jgrSsc5+2t8ZG60wGIbNuCALy8BYm+ReS5gg7gRYXFsdcyGc+eRB3QPerqhbFb0AmYzbk1Uv9tH
 HK81k7BSFTHxkLL4g7q0FY6NkEkRlSNysOwC+je4AxEiQOkYywKxekh0D3e2ILcQEp1jJyLN3si
 m/0i7IvN4+CH+HDjlUjmxYeQPeFyZD/WkCoyLG2vUmvqMh5t0W0ABaA9gKfk0Y1Kn2xlFz9coeL
 77EsK83pw5/dV8T7Z63tvVKQaCVH77TllCD5FZZy1rA845Q1Ums9azrP/ql33D/OeKVLbUHr38b
 51CjLOluYJIWx/sZnkH+Mwj/hW14gGEnUc+HtQbJEg3aW/vuIUhsgnNXA8bETyugnTauOLuKDtN
 O5el7jbvHM6lxkotq4bZ06avtuRUntncQQEwWJ3iGrosbBmVT8/jtpo54bbm6QMPkhzghv5EdBp
 73eKZWW0CjTMk2IRI7A+2yPT2jS/NjVzfj8VSg52nKa168O2U1daN0vYNa8RdJD3mwOUDAVBn08
 /+3sQFy+X0CDCrulEqtHAuNXtq1OczD1ziWLktiw0Hf0LF3x1zx7QVChmQa7BKwdkLiwCzXKorT
 +YnN4QDuABEPq5qtJ1cSCvMMTyM7CgnNATxVXiEJHjqeJAI2XmanB2iQ+kf2g2EqZfowSTJS59d
 Apj462q5Q6NbHN62yNvjBfetwqHg==
Received: from fli4l.lan.fli4l (p54a1b160.dip0.t-ipconnect.de [84.161.177.96])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 5E969A4C5C05;
 Tue,  8 Dec 2026 23:27:22 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:37124)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xb3eb-0000000050L-44DN;
 Tue, 08 Dec 2026 23:27:22 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 23:27:21 +0100
Message-ID: <20261208222721.3150314-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/python3: security bump version to
 3.15.3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://www.python.org/downloads/release/python-3153/
https://docs.python.org/release/3.15.3/whatsnew/changelog.html

Rebased patch set.

Fixes the following security problems:

gh-162577: Update zstd to v1.6.0 in Android, iOS, and Windows builds to address CVE 2026-124851.
gh-162493: Update bundled libexpat to version 2.11.0 for the fixes to CVE 2026-124317, CVE 2026-128241, and CVE 2026-134703.
CVE 2026-16052, gh-161707: http.cookies now raises CookieError on any attempt to set a value string that contains the reserved separator character ; to any attribute except comment.
CVE 2026-115791, gh-161705: Remove sys.path[0] in gzip, tarfile and zipfile command line interface to prevent shadowing standard library modules from extracted files. Issue reported by Jelle Zijlstra, patch by Gregory P. Smith and Victor Stinner.
CVE 2026-124249, gh-161569: Fix http.cookiejar.CookieJar deleting a stored cookie when a response from an unrelated host sets an already expired cookie with a Domain or Path attribute pointing at that cookie. The cookie policy is now consulted before an expired cookie is allowed to delete an existing one.
gh-161192: Update bundled libexpat to version 2.10.0 for the fixes to CVE 2026-113351, CVE 2026-115506, CVE 2026-117610 and CVE 2026-118370.
CVE 2026-116566, gh-160898: socket.getaddrinfo() now rejects null bytes within host and port parameters as this previously caused the values to be silently truncated.
CVE 2026-115559, gh-160369: imaplib.IMAP4.starttls() now rejects unexpected plaintext buffered after the STARTTLS response, preventing it from being processed as TLS-protected data.
gh-160499: Fix unbounded memory growth in asyncio TLS connections when a peer stops reading but keeps sending records that make OpenSSL generate its own replies (such as TLS 1.2 renegotiation alerts). Reading from the peer is now paused when this output accumulates, instead of only when application data does.
gh-160506: Fix os.path.realpath() on Windows returning the wrong path for a broken relative symbolic link reached through a symbolic link to a directory. This allowed tarfile extraction with the 'data' or 'tar' filter to create a file outside the destination directory.
gh-161323: On Windows, the 'tar' and 'data' tarfile extraction filters now refuse member names and link targets that have a drive but are not absolute, such as C:foo, with AbsolutePathError or AbsoluteLinkError. Such members could be extracted outside the destination directory. Fixes CVE 2026-107784.
gh-160420: Fix zoneinfo.ZoneInfo on Windows accepting keys in which a component after a / starts with a drive letter, such as America/C:\file. Such a key could open a file outside the tzdata package; it now raises ValueError.
gh-158907: ProxyBasicAuthHandler and ProxyDigestAuthHandler no longer send credentials in response to 407 from a direct origin. A scheme-less lookup against the origin host could match passwords stored for an HTTPS URL and retry the cleartext request with Proxy-Authorization.
gh-158928: Fix a buffer overflow when initializing a bytearray from an iterator.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed for python3:
https://gitlab.com/bkuhls/buildroot/-/commits/python-3.15.3

Most python package tests also passed:
https://gitlab.com/bkuhls/buildroot/-/commits/450e0ca9ce9ff7488da99aa15572c3c9d14e069f
with some errors unrelated to this bump.

 ...ke-the-build-of-pyc-files-conditional.patch | 16 ++++++++--------
 .../0002-Add-an-option-to-disable-pydoc.patch  | 18 +++++++++---------
 .../0003-Add-an-option-to-disable-IDLE.patch   | 18 +++++++++---------
 ...-move-PY_STDLIB_MOD_SET_NA-further-up.patch |  8 ++++----
 ...-option-to-disable-the-sqlite3-module.patch | 14 +++++++-------
 ...dd-an-option-to-disable-the-tk-module.patch | 18 +++++++++---------
 ...n-option-to-disable-the-curses-module.patch | 14 +++++++-------
 .../0008-Add-an-option-to-disable-expat.patch  | 14 +++++++-------
 ....ac-detect-unusable-termio-operations.patch |  8 ++++----
 package/python3/python3.hash                   |  4 ++--
 package/python3/python3.mk                     |  2 +-
 11 files changed, 67 insertions(+), 67 deletions(-)

diff --git a/package/python3/0001-Make-the-build-of-pyc-files-conditional.patch b/package/python3/0001-Make-the-build-of-pyc-files-conditional.patch
index 8c0d1821d7..577a986fbe 100644
--- a/package/python3/0001-Make-the-build-of-pyc-files-conditional.patch
+++ b/package/python3/0001-Make-the-build-of-pyc-files-conditional.patch
@@ -15,7 +15,7 @@ Signed-off-by: Andrey Smirnov <andrew.smirnov@gmail.com>
 Signed-off-by: Adam Duskett <adam.duskett@amarulasolutions.com>
 [ Vincent Fazio: ported to Python 3.13.2 ]
 Signed-off-by: Vincent Fazio <vfazio@gmail.com>
-[ Bernd Kuhls: ported to Python 3.15.2]
+[ Bernd Kuhls: ported to Python 3.15.3]
 Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 ---
  Makefile.pre.in | 2 ++
@@ -23,18 +23,18 @@ Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
  2 files changed, 9 insertions(+)
 
 diff --git a/Makefile.pre.in b/Makefile.pre.in
-index 95fefcc3a75..ee1f8b0c125 100644
+index d3883e38a90..b2fcdd35eb6 100644
 --- a/Makefile.pre.in
 +++ b/Makefile.pre.in
-@@ -2923,6 +2923,7 @@ libinstall:	all $(srcdir)/Modules/xxmodule.c
+@@ -2927,6 +2927,7 @@ libinstall:	all $(srcdir)/Modules/xxmodule.c
  		patch --force --reject-file "$(abs_builddir)/app-store-compliance.rej" --strip 2 --directory "$(DESTDIR)$(LIBDEST)" --input "$(abs_srcdir)/$(APP_STORE_COMPLIANCE_PATCH)" || true ; \
  	fi
  	@ # Build PYC files for the 3 optimization levels (0, 1, 2)
 +ifeq (@PYC_BUILD@,yes)
- 	-PYTHONPATH=$(DESTDIR)$(LIBDEST) $(RUNSHARED) \
+ 	-PYTHONPATH=$(DESTDIR)$(LIBDEST) $(RUNSHARED_FOR_BUILD) \
  		$(PYTHON_FOR_BUILD) -Wi $(DESTDIR)$(LIBDEST)/compileall.py \
  		-o 0 -o 1 -o 2 $(COMPILEALL_OPTS) -d $(LIBDEST) -f \
-@@ -2932,6 +2933,7 @@ libinstall:	all $(srcdir)/Modules/xxmodule.c
+@@ -2936,6 +2937,7 @@ libinstall:	all $(srcdir)/Modules/xxmodule.c
  		$(PYTHON_FOR_BUILD) -Wi $(DESTDIR)$(LIBDEST)/compileall.py \
  		-o 0 -o 1 -o 2 $(COMPILEALL_OPTS) -d $(LIBDEST)/site-packages -f \
  		-x badsyntax $(DESTDIR)$(LIBDEST)/site-packages
@@ -43,10 +43,10 @@ index 95fefcc3a75..ee1f8b0c125 100644
  # bpo-21536: Misc/python-config.sh is generated in the build directory
  # from $(srcdir)Misc/python-config.sh.in.
 diff --git a/configure.ac b/configure.ac
-index 99238054b9a..6ba882a7fe5 100644
+index 5a6240e721b..caa873dcaba 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -1573,6 +1573,13 @@ fi
+@@ -1589,6 +1589,13 @@ fi
  
  AC_MSG_CHECKING([LDLIBRARY])
  
@@ -61,5 +61,5 @@ index 99238054b9a..6ba882a7fe5 100644
  # library that we build, but we do not want to link against it (we
  # will find it with a -framework option). For this reason there is an
 -- 
-2.47.3
+2.53.0
 
diff --git a/package/python3/0002-Add-an-option-to-disable-pydoc.patch b/package/python3/0002-Add-an-option-to-disable-pydoc.patch
index 2116894daf..253a2a7d27 100644
--- a/package/python3/0002-Add-an-option-to-disable-pydoc.patch
+++ b/package/python3/0002-Add-an-option-to-disable-pydoc.patch
@@ -18,7 +18,7 @@ Signed-off-by: Adam Duskett <aduskett@gmail.com>
 Signed-off-by: Adam Duskett <adam.duskett@amarulasolutions.com>
 [ Vincent Fazio: ported to Python 3.13.2 ]
 Signed-off-by: Vincent Fazio <vfazio@gmail.com>
-[ Bernd Kuhls: ported to Python 3.15.0]
+[ Bernd Kuhls: ported to Python 3.15.3]
 Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 ---
  Makefile.pre.in | 9 ++++++++-
@@ -26,10 +26,10 @@ Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
  2 files changed, 14 insertions(+), 1 deletion(-)
 
 diff --git a/Makefile.pre.in b/Makefile.pre.in
-index ee1f8b0c125..f0a14641a10 100644
+index b2fcdd35eb6..b7ecf50d084 100644
 --- a/Makefile.pre.in
 +++ b/Makefile.pre.in
-@@ -2590,7 +2590,9 @@ bininstall: commoninstall altbininstall
+@@ -2594,7 +2594,9 @@ bininstall: commoninstall altbininstall
  	-rm -f $(DESTDIR)$(BINDIR)/idle3
  	(cd $(DESTDIR)$(BINDIR); $(LN) -s idle$(VERSION) idle3)
  	-rm -f $(DESTDIR)$(BINDIR)/pydoc3
@@ -39,7 +39,7 @@ index ee1f8b0c125..f0a14641a10 100644
  	if test "x$(LIPO_32BIT_FLAGS)" != "x" ; then \
  		rm -f $(DESTDIR)$(BINDIR)/python3-32$(EXE); \
  		(cd $(DESTDIR)$(BINDIR); $(LN) -s python$(VERSION)-32$(EXE) python3-32$(EXE)) \
-@@ -2650,7 +2652,6 @@ LIBSUBDIRS=	asyncio \
+@@ -2654,7 +2656,6 @@ LIBSUBDIRS=	asyncio \
  		profiling/sampling/live_collector \
  		profiling/sampling/_vendor/d3/7.8.5 \
  		profiling/sampling/_vendor/d3-flame-graph/4.1.3 \
@@ -47,7 +47,7 @@ index ee1f8b0c125..f0a14641a10 100644
  		re \
  		site-packages \
  		sqlite3 \
-@@ -2842,6 +2843,10 @@ TESTSUBDIRS=	idlelib/idle_test \
+@@ -2846,6 +2847,10 @@ TESTSUBDIRS=	idlelib/idle_test \
  
  COMPILEALL_OPTS=-j0
  
@@ -58,7 +58,7 @@ index ee1f8b0c125..f0a14641a10 100644
  TEST_MODULES=@TEST_MODULES@
  
  .PHONY: libinstall
-@@ -3073,7 +3078,9 @@ libainstall: all scripts
+@@ -3077,7 +3082,9 @@ libainstall: all scripts
  	$(INSTALL_SCRIPT) python-config.py $(DESTDIR)$(LIBPL)/python-config.py
  	$(INSTALL_SCRIPT) python-config $(DESTDIR)$(BINDIR)/python$(LDVERSION)-config
  	$(INSTALL_SCRIPT) $(SCRIPT_IDLE) $(DESTDIR)$(BINDIR)/idle$(VERSION)
@@ -69,10 +69,10 @@ index ee1f8b0c125..f0a14641a10 100644
  		"`echo $(MACHDEP) | sed 's/^\(...\).*/\1/'`" = "aix" ]; then \
  		echo; echo "Installing support files for building shared extension modules on AIX:"; \
 diff --git a/configure.ac b/configure.ac
-index 6ba882a7fe5..4a7a6670554 100644
+index caa873dcaba..74bf5b32cd5 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -4980,6 +4980,12 @@ AS_VAR_IF([posix_threads], [stub], [
+@@ -5027,6 +5027,12 @@ AS_VAR_IF([posix_threads], [stub], [
    AC_DEFINE([HAVE_PTHREAD_STUBS], [1], [Define if platform requires stubbed pthreads support])
  ])
  
@@ -86,5 +86,5 @@ index 6ba882a7fe5..4a7a6670554 100644
  AH_TEMPLATE([ENABLE_IPV6], [Define if --enable-ipv6 is specified])
  AC_MSG_CHECKING([if --enable-ipv6 is specified])
 -- 
-2.47.3
+2.53.0
 
diff --git a/package/python3/0003-Add-an-option-to-disable-IDLE.patch b/package/python3/0003-Add-an-option-to-disable-IDLE.patch
index 42c4b670fe..707199c4f3 100644
--- a/package/python3/0003-Add-an-option-to-disable-IDLE.patch
+++ b/package/python3/0003-Add-an-option-to-disable-IDLE.patch
@@ -17,7 +17,7 @@ Signed-off-by: Adam Duskett <aduskett@gmail.com>
 Signed-off-by: Adam Duskett <adam.duskett@amarulasolutions.com>
 [ Vincent Fazio: ported to Python 3.13.2 ]
 Signed-off-by: Vincent Fazio <vfazio@gmail.com>
-[ Bernd Kuhls: ported to Python 3.15.2]
+[ Bernd Kuhls: ported to Python 3.15.3]
 Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 ---
  Makefile.pre.in | 9 ++++++++-
@@ -25,10 +25,10 @@ Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
  2 files changed, 14 insertions(+), 1 deletion(-)
 
 diff --git a/Makefile.pre.in b/Makefile.pre.in
-index f0a14641a10..c994e44f46e 100644
+index b7ecf50d084..05b31d7e4fd 100644
 --- a/Makefile.pre.in
 +++ b/Makefile.pre.in
-@@ -2588,7 +2588,9 @@ bininstall: commoninstall altbininstall
+@@ -2592,7 +2592,9 @@ bininstall: commoninstall altbininstall
  	-rm -f $(DESTDIR)$(LIBPC)/python3-embed.pc
  	(cd $(DESTDIR)$(LIBPC); $(LN) -s python-$(VERSION)-embed.pc python3-embed.pc)
  	-rm -f $(DESTDIR)$(BINDIR)/idle3
@@ -38,7 +38,7 @@ index f0a14641a10..c994e44f46e 100644
  	-rm -f $(DESTDIR)$(BINDIR)/pydoc3
  ifeq (@PYDOC@,yes)
  	(cd $(DESTDIR)$(BINDIR); $(LN) -s pydoc$(VERSION) pydoc3)
-@@ -2637,7 +2639,6 @@ LIBSUBDIRS=	asyncio \
+@@ -2641,7 +2643,6 @@ LIBSUBDIRS=	asyncio \
  		ensurepip ensurepip/_bundled \
  		html \
  		http \
@@ -46,7 +46,7 @@ index f0a14641a10..c994e44f46e 100644
  		importlib importlib/resources importlib/metadata \
  		json \
  		logging \
-@@ -2847,6 +2848,10 @@ ifeq (@PYDOC@,yes)
+@@ -2851,6 +2852,10 @@ ifeq (@PYDOC@,yes)
  LIBSUBDIRS += pydoc_data
  endif
  
@@ -57,7 +57,7 @@ index f0a14641a10..c994e44f46e 100644
  TEST_MODULES=@TEST_MODULES@
  
  .PHONY: libinstall
-@@ -3077,7 +3082,9 @@ libainstall: all scripts
+@@ -3081,7 +3086,9 @@ libainstall: all scripts
  	$(INSTALL_SCRIPT) $(srcdir)/install-sh $(DESTDIR)$(LIBPL)/install-sh
  	$(INSTALL_SCRIPT) python-config.py $(DESTDIR)$(LIBPL)/python-config.py
  	$(INSTALL_SCRIPT) python-config $(DESTDIR)$(BINDIR)/python$(LDVERSION)-config
@@ -68,10 +68,10 @@ index f0a14641a10..c994e44f46e 100644
  	$(INSTALL_SCRIPT) $(SCRIPT_PYDOC) $(DESTDIR)$(BINDIR)/pydoc$(VERSION)
  endif
 diff --git a/configure.ac b/configure.ac
-index 4a7a6670554..e5c6ef48f7e 100644
+index 74bf5b32cd5..5d51aafb47e 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -8657,6 +8657,12 @@ AC_SUBST([JIT_SHIM_BUILD_O])
+@@ -8746,6 +8746,12 @@ AC_SUBST([JIT_SHIM_BUILD_O])
  # substitute multiline block, must come after last PY_STDLIB_MOD()
  AC_SUBST([MODULE_BLOCK])
  
@@ -85,5 +85,5 @@ index 4a7a6670554..e5c6ef48f7e 100644
  AC_CONFIG_FILES(m4_normalize([
    Makefile.pre
 -- 
-2.47.3
+2.53.0
 
diff --git a/package/python3/0004-configure.ac-move-PY_STDLIB_MOD_SET_NA-further-up.patch b/package/python3/0004-configure.ac-move-PY_STDLIB_MOD_SET_NA-further-up.patch
index 8978239298..83e07a95ec 100644
--- a/package/python3/0004-configure.ac-move-PY_STDLIB_MOD_SET_NA-further-up.patch
+++ b/package/python3/0004-configure.ac-move-PY_STDLIB_MOD_SET_NA-further-up.patch
@@ -11,14 +11,14 @@ Upstream: N/A
 Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
 [ Vincent Fazio: ported to Python 3.13.2 ]
 Signed-off-by: Vincent Fazio <vfazio@gmail.com>
-[ Bernd Kuhls: ported to Python 3.15.2]
+[ Bernd Kuhls: ported to Python 3.15.3]
 Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 ---
  configure.ac | 13 ++++++-------
  1 file changed, 6 insertions(+), 7 deletions(-)
 
 diff --git a/configure.ac b/configure.ac
-index e5c6ef48f7e..1ad30f4a929 100644
+index 5d51aafb47e..7bd356a4cfb 100644
 --- a/configure.ac
 +++ b/configure.ac
 @@ -101,6 +101,12 @@ AC_DEFUN([PY_CHECK_EMSCRIPTEN_PORT], [
@@ -34,7 +34,7 @@ index e5c6ef48f7e..1ad30f4a929 100644
  AC_SUBST([BASECPPFLAGS])
  if test "$srcdir" != . -a "$srcdir" != "$(pwd)"; then
      # If we're building out-of-tree, we need to make sure the following
-@@ -8105,13 +8111,6 @@ if test -n "$_PYTHREAD_NAME_MAXLEN"; then
+@@ -8194,13 +8200,6 @@ if test -n "$_PYTHREAD_NAME_MAXLEN"; then
  fi
  AC_SUBST([_PYTHREAD_NAME_MAXLEN])
  
@@ -49,5 +49,5 @@ index e5c6ef48f7e..1ad30f4a929 100644
  dnl Modules that are not available on some platforms
  AS_CASE([$ac_sys_system],
 -- 
-2.47.3
+2.53.0
 
diff --git a/package/python3/0005-Add-option-to-disable-the-sqlite3-module.patch b/package/python3/0005-Add-option-to-disable-the-sqlite3-module.patch
index 4a0aee7daf..47d8064c24 100644
--- a/package/python3/0005-Add-option-to-disable-the-sqlite3-module.patch
+++ b/package/python3/0005-Add-option-to-disable-the-sqlite3-module.patch
@@ -14,7 +14,7 @@ Signed-off-by: Adam Duskett <aduskett@gmail.com>
 Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
 [ Vincent Fazio: ported to Python 3.13.2 ]
 Signed-off-by: Vincent Fazio <vfazio@gmail.com>
-[ Bernd Kuhls: ported to Python 3.15.0]
+[ Bernd Kuhls: ported to Python 3.15.3]
 Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 ---
  Makefile.pre.in | 5 ++++-
@@ -22,10 +22,10 @@ Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
  2 files changed, 11 insertions(+), 1 deletion(-)
 
 diff --git a/Makefile.pre.in b/Makefile.pre.in
-index c994e44f46e..6ddced5a68d 100644
+index 05b31d7e4fd..1a89bf6cb51 100644
 --- a/Makefile.pre.in
 +++ b/Makefile.pre.in
-@@ -2655,7 +2655,6 @@ LIBSUBDIRS=	asyncio \
+@@ -2659,7 +2659,6 @@ LIBSUBDIRS=	asyncio \
  		profiling/sampling/_vendor/d3-flame-graph/4.1.3 \
  		re \
  		site-packages \
@@ -33,7 +33,7 @@ index c994e44f46e..6ddced5a68d 100644
  		string \
  		sysconfig \
  		tkinter \
-@@ -2852,6 +2851,10 @@ ifeq (@IDLE@,yes)
+@@ -2856,6 +2855,10 @@ ifeq (@IDLE@,yes)
  LIBSUBDIRS += idlelib idlelib/Icons
  endif
  
@@ -45,10 +45,10 @@ index c994e44f46e..6ddced5a68d 100644
  
  .PHONY: libinstall
 diff --git a/configure.ac b/configure.ac
-index 1ad30f4a929..f9381b83b37 100644
+index 7bd356a4cfb..09918772e26 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -4986,6 +4986,13 @@ AS_VAR_IF([posix_threads], [stub], [
+@@ -5033,6 +5033,13 @@ AS_VAR_IF([posix_threads], [stub], [
    AC_DEFINE([HAVE_PTHREAD_STUBS], [1], [Define if platform requires stubbed pthreads support])
  ])
  
@@ -63,5 +63,5 @@ index 1ad30f4a929..f9381b83b37 100644
  
  AC_ARG_ENABLE(pydoc,
 -- 
-2.47.3
+2.53.0
 
diff --git a/package/python3/0006-Add-an-option-to-disable-the-tk-module.patch b/package/python3/0006-Add-an-option-to-disable-the-tk-module.patch
index 60e6b95463..b1956e81c0 100644
--- a/package/python3/0006-Add-an-option-to-disable-the-tk-module.patch
+++ b/package/python3/0006-Add-an-option-to-disable-the-tk-module.patch
@@ -11,7 +11,7 @@ Signed-off-by: Samuel Martin <s.martin49@gmail.com>
 Signed-off-by: Andrey Smirnov <andrew.smirnov@gmail.com>
 [ Adam Duskett: ported to Python 3.10.0 ]
 Signed-off-by: Adam Duskett <aduskett@gmail.com>
-[ Bernd Kuhls: ported to Python 3.15.2]
+[ Bernd Kuhls: ported to Python 3.15.3]
 Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 [ Adam Duskett: ported to Python 3.12.1 ]
 Signed-off-by: Adam Duskett <adam.duskett@amarulasolutions.com>
@@ -25,10 +25,10 @@ Signed-off-by: Vincent Fazio <vfazio@xes-inc.com>
  2 files changed, 12 insertions(+), 3 deletions(-)
 
 diff --git a/Makefile.pre.in b/Makefile.pre.in
-index 6ddced5a68d..c1e78f2a3dc 100644
+index 1a89bf6cb51..c800a0f694e 100644
 --- a/Makefile.pre.in
 +++ b/Makefile.pre.in
-@@ -2657,7 +2657,6 @@ LIBSUBDIRS=	asyncio \
+@@ -2661,7 +2661,6 @@ LIBSUBDIRS=	asyncio \
  		site-packages \
  		string \
  		sysconfig \
@@ -36,7 +36,7 @@ index 6ddced5a68d..c1e78f2a3dc 100644
  		tomllib \
  		turtledemo \
  		unittest \
-@@ -2791,7 +2790,6 @@ TESTSUBDIRS=	idlelib/idle_test \
+@@ -2795,7 +2794,6 @@ TESTSUBDIRS=	idlelib/idle_test \
  		test/test_pyrepl \
  		test/test_string \
  		test/test_sqlite3 \
@@ -44,7 +44,7 @@ index 6ddced5a68d..c1e78f2a3dc 100644
  		test/test_tomllib \
  		test/test_tomllib/data \
  		test/test_tomllib/data/invalid \
-@@ -2814,7 +2812,6 @@ TESTSUBDIRS=	idlelib/idle_test \
+@@ -2818,7 +2816,6 @@ TESTSUBDIRS=	idlelib/idle_test \
  		test/test_tools \
  		test/test_tools/i18n_data \
  		test/test_tools/msgfmt_data \
@@ -52,7 +52,7 @@ index 6ddced5a68d..c1e78f2a3dc 100644
  		test/test_unittest \
  		test/test_unittest/namespace_test_pkg \
  		test/test_unittest/namespace_test_pkg/bar \
-@@ -2841,6 +2838,11 @@ TESTSUBDIRS=	idlelib/idle_test \
+@@ -2845,6 +2842,11 @@ TESTSUBDIRS=	idlelib/idle_test \
  		test/xmltestdata/c14n-20 \
  		test/zipimport_data
  
@@ -65,10 +65,10 @@ index 6ddced5a68d..c1e78f2a3dc 100644
  
  ifeq (@PYDOC@,yes)
 diff --git a/configure.ac b/configure.ac
-index f9381b83b37..fa4b3492987 100644
+index 09918772e26..83653599422 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -4999,6 +4999,13 @@ AC_ARG_ENABLE(pydoc,
+@@ -5046,6 +5046,13 @@ AC_ARG_ENABLE(pydoc,
  	AS_HELP_STRING([--disable-pydoc], [disable pydoc]),
  	[ PYDOC="${enableval}" ], [ PYDOC=yes ])
  
@@ -83,5 +83,5 @@ index f9381b83b37..fa4b3492987 100644
  AH_TEMPLATE([ENABLE_IPV6], [Define if --enable-ipv6 is specified])
  AC_MSG_CHECKING([if --enable-ipv6 is specified])
 -- 
-2.47.3
+2.53.0
 
diff --git a/package/python3/0007-Add-an-option-to-disable-the-curses-module.patch b/package/python3/0007-Add-an-option-to-disable-the-curses-module.patch
index 60f4bd4a5b..b49a6fde21 100644
--- a/package/python3/0007-Add-an-option-to-disable-the-curses-module.patch
+++ b/package/python3/0007-Add-an-option-to-disable-the-curses-module.patch
@@ -13,7 +13,7 @@ Signed-off-by: Andrey Smirnov <andrew.smirnov@gmail.com>
 Signed-off-by: Adam Duskett <aduskett@gmail.com>
 [ Vincent Fazio: ported to Python 3.13.2 ]
 Signed-off-by: Vincent Fazio <vfazio@gmail.com>
-[ Bernd Kuhls: ported to Python 3.15.2]
+[ Bernd Kuhls: ported to Python 3.15.3]
 Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 ---
  Makefile.pre.in | 5 ++++-
@@ -21,10 +21,10 @@ Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
  2 files changed, 11 insertions(+), 1 deletion(-)
 
 diff --git a/Makefile.pre.in b/Makefile.pre.in
-index c1e78f2a3dc..55c9ca5f02c 100644
+index c800a0f694e..5ffdc562ebd 100644
 --- a/Makefile.pre.in
 +++ b/Makefile.pre.in
-@@ -2632,7 +2632,6 @@ LIBSUBDIRS=	asyncio \
+@@ -2636,7 +2636,6 @@ LIBSUBDIRS=	asyncio \
  		concurrent concurrent/futures concurrent/interpreters \
  		csv \
  		ctypes ctypes/macholib \
@@ -32,7 +32,7 @@ index c1e78f2a3dc..55c9ca5f02c 100644
  		dbm \
  		email email/mime \
  		encodings \
-@@ -2843,6 +2842,10 @@ LIBSUBDIRS += tkinter
+@@ -2847,6 +2846,10 @@ LIBSUBDIRS += tkinter
  TESTSUBDIRS += test/test_tkinter test/test_ttk
  endif
  
@@ -44,10 +44,10 @@ index c1e78f2a3dc..55c9ca5f02c 100644
  
  ifeq (@PYDOC@,yes)
 diff --git a/configure.ac b/configure.ac
-index fa4b3492987..3c88f407672 100644
+index 83653599422..1a7e2c3fe24 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -4993,6 +4993,13 @@ AC_ARG_ENABLE(sqlite3,
+@@ -5040,6 +5040,13 @@ AC_ARG_ENABLE(sqlite3,
  AS_IF([test "$SQLITE3" = "no"],
        [PY_STDLIB_MOD_SET_NA([_sqlite3])])
  
@@ -62,5 +62,5 @@ index fa4b3492987..3c88f407672 100644
  
  AC_ARG_ENABLE(pydoc,
 -- 
-2.47.3
+2.53.0
 
diff --git a/package/python3/0008-Add-an-option-to-disable-expat.patch b/package/python3/0008-Add-an-option-to-disable-expat.patch
index 14c8360790..807b073fdb 100644
--- a/package/python3/0008-Add-an-option-to-disable-expat.patch
+++ b/package/python3/0008-Add-an-option-to-disable-expat.patch
@@ -19,7 +19,7 @@ Signed-off-by: Andrey Smirnov <andrew.smirnov@gmail.com>
 Signed-off-by: Adam Duskett <aduskett@gmail.com>
 [ Vincent Fazio: ported to Python 3.13.2 ]
 Signed-off-by: Vincent Fazio <vfazio@gmail.com>
-[ Bernd Kuhls: ported to Python 3.15.2]
+[ Bernd Kuhls: ported to Python 3.15.3]
 Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 ---
  Makefile.pre.in |  5 ++++-
@@ -27,10 +27,10 @@ Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
  2 files changed, 17 insertions(+), 12 deletions(-)
 
 diff --git a/Makefile.pre.in b/Makefile.pre.in
-index 55c9ca5f02c..40ae1c38076 100644
+index 5ffdc562ebd..fedcd2335fe 100644
 --- a/Makefile.pre.in
 +++ b/Makefile.pre.in
-@@ -2662,7 +2662,6 @@ LIBSUBDIRS=	asyncio \
+@@ -2666,7 +2666,6 @@ LIBSUBDIRS=	asyncio \
  		urllib \
  		venv venv/scripts venv/scripts/common venv/scripts/posix \
  		wsgiref \
@@ -38,7 +38,7 @@ index 55c9ca5f02c..40ae1c38076 100644
  		xmlrpc \
  		zipfile zipfile/_path \
  		zoneinfo \
-@@ -2860,6 +2859,10 @@ ifeq (@SQLITE3@,yes)
+@@ -2864,6 +2863,10 @@ ifeq (@SQLITE3@,yes)
  LIBSUBDIRS += sqlite3
  endif
  
@@ -50,10 +50,10 @@ index 55c9ca5f02c..40ae1c38076 100644
  
  .PHONY: libinstall
 diff --git a/configure.ac b/configure.ac
-index 3c88f407672..1e4c14b9e15 100644
+index 1a7e2c3fe24..bb328eefaec 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -4265,17 +4265,19 @@ LIBS="$withval $LIBS"
+@@ -4312,17 +4312,19 @@ LIBS="$withval $LIBS"
  [AC_MSG_RESULT([no])])
  
  # Check for use of the system expat library
@@ -85,5 +85,5 @@ index 3c88f407672..1e4c14b9e15 100644
    LIBEXPAT_LDFLAGS=${LIBEXPAT_LDFLAGS-"-lexpat"}
    LIBEXPAT_INTERNAL=
 -- 
-2.47.3
+2.53.0
 
diff --git a/package/python3/0009-configure.ac-detect-unusable-termio-operations.patch b/package/python3/0009-configure.ac-detect-unusable-termio-operations.patch
index 0833eff46f..591df13d09 100644
--- a/package/python3/0009-configure.ac-detect-unusable-termio-operations.patch
+++ b/package/python3/0009-configure.ac-detect-unusable-termio-operations.patch
@@ -15,7 +15,7 @@ done using a new m4 macro PY_CHECK_IOCTL.
 
 Upstream: https://github.com/python/cpython/pull/142380
 Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
-[ Bernd Kuhls: ported to Python 3.15.2]
+[ Bernd Kuhls: ported to Python 3.15.3]
 Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 ---
  Modules/termios.c |  8 ++++----
@@ -53,7 +53,7 @@ index 38743e176f0..a2defe4b270 100644
  #endif
  #ifdef TCSETS
 diff --git a/configure.ac b/configure.ac
-index 1e4c14b9e15..f3048cda3c6 100644
+index bb328eefaec..6ffcdc66476 100644
 --- a/configure.ac
 +++ b/configure.ac
 @@ -107,6 +107,26 @@ AC_DEFUN([PY_STDLIB_MOD_SET_NA], [
@@ -83,7 +83,7 @@ index 1e4c14b9e15..f3048cda3c6 100644
  AC_SUBST([BASECPPFLAGS])
  if test "$srcdir" != . -a "$srcdir" != "$(pwd)"; then
      # If we're building out-of-tree, we need to make sure the following
-@@ -8685,6 +8705,12 @@ AC_ARG_ENABLE(idle3,
+@@ -8774,6 +8794,12 @@ AC_ARG_ENABLE(idle3,
  	AS_HELP_STRING([--disable-idle3], [disable idle3 IDE]),
  	[ IDLE="${enableval}" ], [ IDLE=yes ])
  
@@ -97,5 +97,5 @@ index 1e4c14b9e15..f3048cda3c6 100644
  AC_CONFIG_FILES(m4_normalize([
    Makefile.pre
 -- 
-2.47.3
+2.53.0
 
diff --git a/package/python3/python3.hash b/package/python3/python3.hash
index 89e7ba06e7..00bb45d7dd 100644
--- a/package/python3/python3.hash
+++ b/package/python3/python3.hash
@@ -1,4 +1,4 @@
-# From https://www.python.org/downloads/release/python-3152/
-sha256  8b5536d280142ecf6cdfe15d12a21ba1c65e300bbf7b28a8d0cdb849575797de  Python-3.15.2.tar.xz
+# From https://www.python.org/downloads/release/python-3153/
+sha256  56662f9aa410e0477977b21dcda5f81884e5e0083c915e7259d2f4ccde4fb1a8  Python-3.15.3.tar.xz
 # Locally computed
 sha256  b0e25a78cffb43f4d92de8b61ccfa1f1f98ecbc22330b54b5251e7b6ba010231  LICENSE
diff --git a/package/python3/python3.mk b/package/python3/python3.mk
index d68353763c..350db65289 100644
--- a/package/python3/python3.mk
+++ b/package/python3/python3.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 PYTHON3_VERSION_MAJOR = 3.15
-PYTHON3_VERSION = $(PYTHON3_VERSION_MAJOR).2
+PYTHON3_VERSION = $(PYTHON3_VERSION_MAJOR).3
 PYTHON3_SOURCE = Python-$(PYTHON3_VERSION).tar.xz
 PYTHON3_SITE = https://python.org/ftp/python/$(PYTHON3_VERSION)
 PYTHON3_LICENSE = Python-2.0, others
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
