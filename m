Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06095606A335
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 11:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qb2my99+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=ix8pDYMd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D23680C76;
	Tue, 29 Dec 2026 11:03:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cabY6W070zML; Tue, 29 Dec 2026 11:03:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 81E6D80C7B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798542216;
	b=Uws/XgCMxtxczVnzppJziq/fpDR2uUf03s6SZvrhU+a+frCJ/A0xpTO7O5BwF92v26W3
	 yj1PWDqFMBZqL7/NyiX0lweBaMXn+kh/i93lRrgrU8TRpC39JZasthok7sQGl/P5pvfrY
	 gVZXJJ7T2jVnNQYxWTclMRluNbiAqhrGqHWYgCwIvvaQ3gRb4UuB4TmsK2feiC8PAEd7P
	 6L+0j48wqZKGem+6Oc7380dWnI97VKS7p54IOToGv2Czlk2Eq8dy+9i1WPHRB33datgSR
	 DY2YuyPmNPvH9IflLE9kHHm6M+H/EFWaF8p2Ph2+Cg2VzQ4/xdeISMf5J/nthynkGMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798542216;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=+5YGXfAt4qCpDMTnZwxKIvwzvqaGQQn3c10e1L3QvwA=;
	b=Lmq2LFjo2a4yjweXIBG+Xaj3iGplQkd2hi2eR2tkdV42Y6Si9eZkEIOISbrewj0CQwwK
	 5MSn+qfS9zvKD4Wzw339ApZl/npzagNFc7ChbUoBLrdzD7WDRl1oqUcQsl3KPEqfphJ5f
	 uZT2MEUJnQuDNl/9VIi+E5PveCGz7cbO0bJel+d4kmvK1tDhLslVeZHKktPpeN/Q7FKeD
	 XVV8HxpDTgqcGkhmceTkgfTE8Wv66QVaHdr7CYGY8oMUSV+s6axkRTz9ENbxQobPIs+/a
	 QAr9IzfOhwz7GUzCj/CsohIW0YY+wSLklmyYMWNxcZUnCTwGeCvnairTKBnzF3IcqYg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798542216;
	bh=+5YGXfAt4qCpDMTnZwxKIvwzvqaGQQn3c10e1L3QvwA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=qb2my99+hEUtqrec5Cjg+1/1+PQCPrWf/aj0RIz/fNRoAM/fw8LPnFFfa4+mrFzCV
	 nC0JOeNxKpq1sQ8g27v35H8TeybsU3Z7rxKKxN1mN2TBdJsL/L5YcKHMHkXMPmyNAP
	 JyPbrYnNX3fS5vCRqEwCbBaB842UVIG92akhW4PnxhOhkPucjvBCjmmf9f08m51FnV
	 qX/k0NsyKiK4M+HXdHE9ggAodtWVUmLQKFKQqhvs59doVPBRGvMr2paKtePweV9hWc
	 1otVeZMEfxnKHR+LS/bL1PiIu/dWPcutJO8qBcZZ7hJg578RtkljNXebuRqAcO7yco
	 kuzVtn+gWlCkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 81E6D80C7B;
	Tue, 29 Dec 2026 11:03:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CA64EA0F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:03:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B06634030A
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:03:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I7CJsH2yqUwy for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 11:03:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 363C240312
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::529"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::529; helo=mail-ed1-x529.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ix8pDYMd
Received: from mail-ed1-x529.google.com (mail-ed1-x529.google.com
 [IPv6:2a00:1450:4864:20::529])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 363C240312
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:03:31 +0000 (UTC)
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-6c30ea07359so8592916a12.2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 03:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798542210; x=1799147010; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8MxOsfLl4d3iJHyoup3CxdmvOANVqiXRlGaXIgvWMPw=;
 b=ix8pDYMdCa1ge2HG9KZFg+W8kUu7FS3/aLXYJLdLBGlI+kWHVfGHVh2m4V2ZPdrqsl
 cXD0wJqwEXQnHbt8hlLbx5QmvGsvkil+x/3ohg/KouoJ8IPXcyBIxU/r3HuJGK1PGSOL
 yCZ6yIpC/uJPUeoZn5Giopuyh4hWO0dNuj2JJfZxW14rqu29VG7F1pC0xkw5Ao2uNwuS
 sI4V+qhtgk20WvK4CrPSlsfnjLrcNhwKsqVRV+iTMjf0VPinspsw0h/i4M1hHR1miprJ
 5up3dZR34YBvmSrhv5P6DneiW1O0rGotZPX7YS2TdlesPjEwW88FpQciUOquDJerI+zB
 o33A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798542210; x=1799147010;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8MxOsfLl4d3iJHyoup3CxdmvOANVqiXRlGaXIgvWMPw=;
 b=pYOBamMbpKOqCh32pGAexSbx1FUYukwIAhy/wZga7r9e/5kOf5/LBKrNRKEIUa+m0L
 cLUqZBXgoLBcYowAGEsMXlNA7MukKbkB3piWQ8MFsilP2i5iQQTMODfe9QVDeLx/zEGx
 rECEybszdPm1Lv8aourDWxZhcB7pK8CEx2mxohvlJJODzZKTi6kGvnZGTZZPjzLpMd9k
 LYtKIG4zO2JDm2FUMiI6zuqgLY9PSaW0XdZcXzu3QmPCgQUu6KzeKqZgzLaj/BbOG6CN
 JI/smRrTWpxv9NFfT3pNFAJei5Tag7o9/K8A4k1VPVQ/x2xnyJCFFFDllZwg3bl8LH9i
 cqnw==
X-Gm-Message-State: AB4q+uFLRfrbGxDooYRyUBpL+VVRkKNe9l20DpYFg2wKmTUc2kyNF1Qc
 CEzpJkTANl9rVz0hyDaE3YHxMfGG1suBqAH+HhIcazbBYnYkx+8ws/Q0V0fTNQ==
X-Gm-Gg: AZFdTZeBP0AWygK45xS1W5FiaXSA12zoqTbjXTnuG/AphKcZpTlmqVrHP4jhDgV7eqE
 gwEvAFEIIabNv2QW3eIoPVm9GD48PHmQFsimSaRTXl3BSD6dBojPQAS9Aw1TsfQZeQg0cGHUHSW
 bGi7tFkyKS18CwEbFESpcEtYjTMl/AY5E74NDVqyPlwnTTjFG6MxfCJsb52UtTqOqf4DV8ctSW9
 SQ6kxE0cWyc+FWALWYAQXEZ+UP+w80KyJ6VDF9+GrgBnJtXcfCEtbNK3/39/vcadYdGC3ObPh3/
 hXspT3F5f6quX/12QN4Csi5ha3fZ8uq/rLEtpXbSOh2ttfhZrUVeyCGovE04EYol3x+lDnnJaRi
 A1WR0Zr0f4jWaIgLoyn7z4Qs4auGFz6SNUGZtVUPIiyM2QPy7rp0KBJRWrBWMO3KFFZruRr1x2w
 s68H06/F2RdseNkYeT+cRooOzjlmEpz8nkZkqVxDHtwFHa00ONhvP7DT5TjRbPR1N9rW3C7c8RE
 MXj0QaBvNGj5tPo2uv6bguk3fKmOVyTEM7n0vk3O+D1JRymlrOYPtKzEndrl1YeZbhH5mmFi5WC
 W7lKMvhyb/btnOr/+Coclr5uIdy80yyjKGJe3CqB5yUNnAWA9lU+9Z0G8kKK14pqj2Ys7fBIHYP
 GJ6zns7RoXWhnZZnX/skXG49MlESY8g==
X-Received: by 2002:a17:907:ea8:b0:c56:710c:8d3e with SMTP id
 a640c23a62f3a-c59ea80ec85mr1353309166b.30.1798542210086; 
 Tue, 29 Dec 2026 03:03:30 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a43eb7dsm871580666b.9.2026.12.29.03.03.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:03:29 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 12:03:28 +0100
Message-Id: <20261229110328.3920506-2-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229110328.3920506-1-yegorslists@googlemail.com>
References: <20261229110328.3920506-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/ser2net: security bump to version
 4.6.11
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
 Francisco Gonzalez <gzmorell@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/cminyard/ser2net/releases/tag/v4.6.9
https://github.com/cminyard/ser2net/releases/tag/v4.6.10
https://github.com/cminyard/ser2net/releases/tag/v4.6.11

These releases fix CVE-2026-146756 (GHSA-mc87-h323-gqh5) and
GHSA-5f5v-7fm8-hc26.

Drop the patch, which is included upstream, and autoreconf, which was
only needed for it.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...-crypt-when-crypt_r-is-not-available.patch | 140 ------------------
 package/ser2net/ser2net.hash                  |   6 +-
 package/ser2net/ser2net.mk                    |   4 +-
 3 files changed, 4 insertions(+), 146 deletions(-)
 delete mode 100644 package/ser2net/0001-Fallback-to-crypt-when-crypt_r-is-not-available.patch

diff --git a/package/ser2net/0001-Fallback-to-crypt-when-crypt_r-is-not-available.patch b/package/ser2net/0001-Fallback-to-crypt-when-crypt_r-is-not-available.patch
deleted file mode 100644
index a90095fd89..0000000000
--- a/package/ser2net/0001-Fallback-to-crypt-when-crypt_r-is-not-available.patch
+++ /dev/null
@@ -1,140 +0,0 @@
-From 6af8ca88193b66b0309d9ca355d6c551e0fc1fbe Mon Sep 17 00:00:00 2001
-From: Mattia Narducci <mattianarducci1@gmail.com>
-Date: Fri, 14 Aug 2026 21:55:11 +0200
-Subject: [PATCH] Fallback to crypt() when crypt_r() is not available
-
-Use crypt(3) for hashed passwords on systems where libcrypt does not
-provide the reentrant crypt_r(3), eg. uClibc. Calls to crypt() are
-guarded by a global lock.
-
-Signed-off-by: Mattia Narducci <mattianarducci1@gmail.com>
-Signed-off-by: Corey Minyard <corey@minyard.net>
-
-Upstream: https://github.com/cminyard/ser2net/commit/6af8ca88193b66b0309d9ca355d6c551e0fc1fbe
-
-Signed-off-by: Mattia Narducci <mattianarducci1@gmail.com>
----
- auth.c       | 12 ++++++++++++
- configure.ac | 11 ++++++-----
- ser2net.c    | 14 ++++++++++++++
- ser2net.h    |  4 ++++
- 4 files changed, 36 insertions(+), 5 deletions(-)
-
-diff --git a/auth.c b/auth.c
-index 7e53069..1af057b 100644
---- a/auth.c
-+++ b/auth.c
-@@ -33,6 +33,10 @@
- #include <gensio/gensio_list.h>
- #include "ser2net.h"
- 
-+#ifndef HAVE_CRYPT_R
-+#include <gensio/gensio_os_funcs_public.h>
-+#endif
-+
- #if defined(USE_PAM)
- #include <pwd.h>
- #include <security/pam_appl.h>
-@@ -288,7 +292,9 @@ handle_password(struct gensio *net, const char *authdir, const char *password)
-     char readpw[256], *s;
-     int err;
-     bool hashed = true;
-+#ifdef HAVE_CRYPT_R
-     struct crypt_data cdata;
-+#endif
-     char *newhash;
- 
-     len = sizeof(username);
-@@ -341,7 +347,13 @@ handle_password(struct gensio *net, const char *authdir, const char *password)
- 	return GE_NOTSUP;
-     }
- 
-+#ifdef HAVE_CRYPT_R
-     newhash = crypt_r(password, readpw, &cdata);
-+#else
-+    gensio_os_funcs_lock(so, crypt_lock);
-+    newhash = crypt(password, readpw);
-+    gensio_os_funcs_unlock(so, crypt_lock);
-+#endif
-     if (!newhash)
- 	return GE_NOTSUP;
- 
-diff --git a/configure.ac b/configure.ac
-index 1ac44f2..1814286 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -39,11 +39,12 @@ if test "x$use_pam" != "xno"; then
-     AC_DEFINE([USE_PAM], [], [Enable PAM support])
- fi
- 
--have_crypt_r=no
--AC_CHECK_LIB(crypt, crypt_r, [have_crypt_r=yes], [])
--if test $have_crypt_r != "yes"; then
--  AC_MSG_ERROR([No libcrypt with crypt_r()])
--fi
-+AC_CHECK_LIB(crypt, crypt_r,
-+  [AC_DEFINE([HAVE_CRYPT_R], [1], [Define if you have crypt_r() in libcrypt])],
-+  [AC_CHECK_LIB(crypt, crypt, [],
-+    [AC_MSG_ERROR([No libcrypt with crypt_r() or crypt()])]
-+  )]
-+)
- LIBS="$LIBS -lcrypt"
- 
- AC_ARG_WITH(sysfs-led-support,
-diff --git a/ser2net.c b/ser2net.c
-index 04cbb00..17e0c23 100644
---- a/ser2net.c
-+++ b/ser2net.c
-@@ -604,6 +604,9 @@ do_detach(void)
- 
- static struct gensio_lock *config_lock;
- static struct gensio_lock *maint_lock;
-+#ifndef HAVE_CRYPT_R
-+struct gensio_lock *crypt_lock;
-+#endif
- 
- static int in_config_read = 0;
- 
-@@ -1011,6 +1014,14 @@ main(int argc, char *argv[])
- 	return 1;
-     }
- 
-+#ifndef HAVE_CRYPT_R
-+    crypt_lock = gensio_os_funcs_alloc_lock(so);
-+    if (!crypt_lock) {
-+	fprintf(stderr, "Could not alloc ser2net crypt lock\n");
-+	return 1;
-+    }
-+#endif
-+
-     err = init_dataxfer();
-     if (err) {
- 	fprintf(stderr,
-@@ -1098,6 +1109,9 @@ main(int argc, char *argv[])
-     if (config_lines)
- 	free(config_lines);
- 
-+#ifndef HAVE_CRYPT_R
-+    gensio_os_funcs_free_lock(so, crypt_lock);
-+#endif
-     gensio_os_funcs_free_lock(so, maint_lock);
-     gensio_os_funcs_free_lock(so, config_lock);
-     gensio_os_funcs_free(so);
-diff --git a/ser2net.h b/ser2net.h
-index 8bc9227..d9e361b 100644
---- a/ser2net.h
-+++ b/ser2net.h
-@@ -66,6 +66,10 @@ int sub_time(gensio_time *left, gensio_time *right);
-    integer was invalid.  Spaces are not handled. */
- int scan_int(const char *str);
- 
-+#ifndef HAVE_CRYPT_R
-+/* Used to avoid races in crypt() when crypt_r() is not available */
-+extern struct gensio_lock *crypt_lock;
-+#endif
- /*
-  * Handle authorization events from accepters.
-  */
--- 
-2.55.0
-
diff --git a/package/ser2net/ser2net.hash b/package/ser2net/ser2net.hash
index 19ced28655..a66258a550 100644
--- a/package/ser2net/ser2net.hash
+++ b/package/ser2net/ser2net.hash
@@ -1,6 +1,6 @@
 # From https://sourceforge.net/projects/ser2net/files/ser2net/
-md5  91594fb9c1d8e03a99a1739539919eba  ser2net-4.6.8.tar.gz
-sha1  ee8c12ce23ee3ebc54a845c2416bee0b6f4ea18c  ser2net-4.6.8.tar.gz
+md5  8961c5f55dbae576fc66f047245a156e  ser2net-4.6.11.tar.gz
+sha1  c68e2983ac2bc7264bab7e6e8ecd0abe673db547  ser2net-4.6.11.tar.gz
 # Locally computed:
-sha256  e651adcc4cc0d0ceaa36e5997dab9ea7f8aea732b4c87ba6018d2dcc88fbe8e3  ser2net-4.6.8.tar.gz
+sha256  0d941b70b1f52e51f0bf32c346acb211feb4bdbee9bf55001371779a16266539  ser2net-4.6.11.tar.gz
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  COPYING
diff --git a/package/ser2net/ser2net.mk b/package/ser2net/ser2net.mk
index bd8f9dc399..e99248225c 100644
--- a/package/ser2net/ser2net.mk
+++ b/package/ser2net/ser2net.mk
@@ -4,13 +4,11 @@
 #
 ################################################################################
 
-SER2NET_VERSION = 4.6.8
+SER2NET_VERSION = 4.6.11
 SER2NET_SITE = https://downloads.sourceforge.net/project/ser2net/ser2net
 SER2NET_LICENSE = GPL-2.0+
 SER2NET_LICENSE_FILES = COPYING
 SER2NET_DEPENDENCIES = gensio libyaml
-# We are patching configure.ac
-SER2NET_AUTORECONF = YES
 
 ifeq ($(BR2_PACKAGE_LIBXCRYPT),y)
 SER2NET_DEPENDENCIES += libxcrypt
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
