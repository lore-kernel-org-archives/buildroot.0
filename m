Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A43606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 17:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jbUU4gMV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ajc6TtCw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 426DF80C75;
	Mon, 21 Dec 2026 17:05:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l0eY8wszTRDM; Mon, 21 Dec 2026 17:05:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 543BD80D81
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797872723;
	b=QmqiNboh6tVDrxpgNYjVEo3RkCJFu7Su/QLiiDpiyquedfe65Yf6ztYvUmqKvX+HRPsw
	 bbgQ+V24wf6fIgMJabQbCbe1c1MIj989f3IHBnVKp4IYJmKEn1E9ZfL96cU+on2ZdHZA0
	 b7xtnuCYPc6b7EyTTbaDVebx9P928UlNY82MAlwy+97+N2LArrF8T+ELWaAlzkj9VSTc2
	 uV75LoFbOcWRpweauoXpbjzXcHxJhvI0pDAR/5zkO1qjbjsp6sF6CAItJ3KoxUJ5FhTM+
	 jbizov9MtCsNEeUf2QVQWrDGOC1ErvOyRlSC/CCdrHD3TZJdJwaSyFOOQ2QvpAdOg9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797872723;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=GOhntY5aRMs4kxP5eA5DWzqjLGP03OKT/Lb1IviJO3U=;
	b=dc0cXyyqZdJwvASJZkdO3b3nK6TbTFymAwaEbkgeBkiuBPVFj8CipyBwA0+VQ1RKukAY
	 vgGQDifcFLBQsptskgmb1OxElGpI9FNraHw5hf8KV+v3ekruzaWSyGp+NLTQcWjV+FxNe
	 yYycvfbyP+Q27yldxl04qbUYHnWbVQjIcnXlEf3wQhdruvy1uirZ312cJb21P5Dnm/tDw
	 6C4WCmT2WIN6HgYwEAWx+9vyoWx1z2fM9zFEiTQdbXlpZP/AuFOU7uG7sgtoubDtujWx2
	 7Safv6L9Gg0n6Xhi8RCum4IyKyOugoQxQVa6+j19bMq2uS5Ge5k0sNh/YSM2+ES5R8Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ajc6TtCw;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797872723;
	bh=GOhntY5aRMs4kxP5eA5DWzqjLGP03OKT/Lb1IviJO3U=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jbUU4gMVaC+7EXCkhBtGcYpMHih7tFHCty36R4HYml5eWi8XZunlETLSXrH2MR3Q+
	 Px+JXyi2SubvtOOrZ2dJuJs084fV5GSw9UJm2QzCUZ2ViUj0EfdVvmYLJKyIFhrvFz
	 b1WIyGoSORW/p7p9dj7ue/cZPvrkzeoIw/di5awKsty8Svf6RR5OfdCbqf7mpkIsyB
	 LWweTib+I2BZD8+ZVoDw7G+KtaKg1fpgJCC+/nXwjvBJMZhUlP0skElhkPwO3JEP0Y
	 Pwl3JkfV1Z38cIN+INfOGkdcCnHmypxVpaZDfqAQaaNOPttlozt3ObHSEuzASVmDi6
	 KvlXZMdldAh+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 543BD80D81;
	Mon, 21 Dec 2026 17:05:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D7208330
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:05:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BCC2F80D81
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:05:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 96FolgV5l4pD for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 17:05:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6814C80D84
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ajc6TtCw
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6814C80D84
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:05:19 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fgp3xLFUv2DgZfgp3xNZGu; Mon, 21 Dec 2026 18:05:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797872717; bh=cTQoAoS8KTMHU1ojU9yxXD3m8LbX4lHx0BdWW00Tx1c=;
 h=From:To:Subject:Date:MIME-Version;
 b=ajc6TtCwnyWS+k4+ZeI9gj5YjTmYACFNIMTsqWi7mfwmz66Cit7D7M3IoF1yCCY5f
 6wdMHevKrWNsejEVDFwbtsyufA4CT4blrRHqbLchRlGXRYZkoLd2gvBkEou5PTv33Q
 MJihRojVdxR8vRMogRZPK5uYmRVvQf5ubQ7c9i6QHL4U4YpdI4wMakdNA+/+6ZJc5H
 yMsMNw5lSM1xLo1bCR4IzG653sxnpF8OFOCq6Lnl69NqVP2Q3DY58CdwYnnIbAN8ix
 HrqMkr70jdafxR9+1yzu2LrzRlk8fVZMqaPu5jCC/YJEKQsqSuliiV+ZLg3WXP7n7N
 BYFnRdGmVFLyA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 21 Dec 2026 18:05:17 +0100
Message-ID: <20261221170517.2121707-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGHpdJgzP2vWJUgKhu7XMoUazhOb4zQT9E5wIgUTB1tv8AM6uzj+w9CrIhmoRpJQq7opvY5+f+ovAUUXzDyFF0xzv8hwORXNO4vKMZQP4+B8b4qzvAHb
 OM1kXDQQjDbPrQlyie2LfLXhyEjfUop1saz0Rp9/3niRkojUyMUP+uUYhV4emaAb7zcjZprTcN4KMT0G+B0WAiwK34xzSyeL865+c2gX/Zh/MDX7T1xWBkPc
 rLFQvy00FETC4Y1W8XQQcvqfNcSWLIjr17Zym72xUVI=
Subject: [Buildroot] [PATCH] package/swupdate: bump to version 2026.12.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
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

This release hardens the CMS signature verification with OpenSSL (the
KeyUsage of a code signer must allow digitalSignature) and fixes, among
others, the truncation of image offsets of 4 GiB and more that
overwrote the stack on 32-bit systems.

Release notes:
https://github.com/sbabic/swupdate/releases/tag/2026.12.1

Drop 0001-mongoose-fix-build-with-glibc-2.25.patch, it is part of this
release.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...1-mongoose-fix-build-with-glibc-2.25.patch | 113 ------------------
 package/swupdate/swupdate.hash                |   2 +-
 package/swupdate/swupdate.mk                  |   2 +-
 3 files changed, 2 insertions(+), 115 deletions(-)
 delete mode 100644 package/swupdate/0001-mongoose-fix-build-with-glibc-2.25.patch

diff --git a/package/swupdate/0001-mongoose-fix-build-with-glibc-2.25.patch b/package/swupdate/0001-mongoose-fix-build-with-glibc-2.25.patch
deleted file mode 100644
index c83369579b..0000000000
--- a/package/swupdate/0001-mongoose-fix-build-with-glibc-2.25.patch
+++ /dev/null
@@ -1,113 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Yegor Yefremov <yegorslists@googlemail.com>
-Date: Thu, 10 Dec 2026 15:30:35 +0100
-Subject: [PATCH] mongoose: fix build with glibc < 2.25
-
-Commit 073d8e46 ("mongoose: track digest auth nonces to prevent replay
-and fail closed") uses getrandom() from <sys/random.h>, which glibc
-only provides since version 2.25, so the build fails with older
-versions:
-
-  mongoose/mongoose_interface.c:20:24: fatal error: sys/random.h: No such file or directory
-
-Read /dev/urandom instead with glibc < 2.25. In both cases, retry on
-EINTR and short reads and keep failing if not enough random bytes can
-be read.
-
-Upstream: https://groups.google.com/g/swupdate/c/kCrZSqGeO-A/m/1hnzlmg5BwAJ
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
-Assisted-by: Claude:claude-opus-5-5
----
- mongoose/mongoose_interface.c | 55 +++++++++++++++++++++++++++++++++--
- 1 file changed, 53 insertions(+), 2 deletions(-)
-
-diff --git a/mongoose/mongoose_interface.c b/mongoose/mongoose_interface.c
-index a8f0ac2b..b54de0d1 100644
---- a/mongoose/mongoose_interface.c
-+++ b/mongoose/mongoose_interface.c
-@@ -17,7 +17,6 @@
- #include <ctype.h>
- #include <errno.h>
- #include <time.h>
--#include <sys/random.h>
- #include <stdio.h>
- #include <stdlib.h>
- #include <string.h>
-@@ -28,6 +27,22 @@
- 
- #include <getopt.h>
- 
-+/*
-+ * getrandom() and <sys/random.h> are only available since glibc 2.25:
-+ * read /dev/urandom with older versions.
-+ */
-+#if defined(__GLIBC__) && !defined(__UCLIBC__)
-+#if !__GLIBC_PREREQ(2, 25)
-+#define NO_GETRANDOM
-+#endif
-+#endif
-+
-+#ifdef NO_GETRANDOM
-+#include <fcntl.h>
-+#else
-+#include <sys/random.h>
-+#endif
-+
- #include <network_ipc.h>
- #include <webserver_interface.h>
- #include <parselib.h>
-@@ -244,6 +259,42 @@ static bool digest_nonce_expired(const struct digest_nonce *n, time_t now)
- 	return now - n->issued >= NONCE_LIFETIME;
- }
- 
-+/*
-+ * Fill buf with random bytes from the kernel. Return 0 on success,
-+ * -1 if not enough random bytes can be read.
-+ */
-+static int get_random_bytes(void *buf, size_t len)
-+{
-+	unsigned char *p = buf;
-+	ssize_t n;
-+#ifdef NO_GETRANDOM
-+	int fd = open("/dev/urandom", O_RDONLY | O_CLOEXEC);
-+
-+	if (fd < 0)
-+		return -1;
-+#endif
-+
-+	while (len > 0) {
-+#ifdef NO_GETRANDOM
-+		n = read(fd, p, len);
-+#else
-+		n = getrandom(p, len, 0);
-+#endif
-+		if (n < 0 && errno == EINTR)
-+			continue;
-+		if (n <= 0)
-+			break;
-+		p += n;
-+		len -= (size_t)n;
-+	}
-+
-+#ifdef NO_GETRANDOM
-+	close(fd);
-+#endif
-+
-+	return len == 0 ? 0 : -1;
-+}
-+
- /*
-  * Create a new random nonce, reusing a free or expired slot,
-  * or the oldest one if the table is full.
-@@ -266,7 +317,7 @@ static const char *digest_nonce_new(void)
- 			slot = n;
- 	}
- 
--	if (getrandom(rnd, sizeof(rnd), 0) != (ssize_t)sizeof(rnd)) {
-+	if (get_random_bytes(rnd, sizeof(rnd)) < 0) {
- 		ERROR("Cannot generate nonce for digest authentication");
- 		return NULL;
- 	}
--- 
-2.34.1
-
diff --git a/package/swupdate/swupdate.hash b/package/swupdate/swupdate.hash
index d3912b6e6e..ab568a4d57 100644
--- a/package/swupdate/swupdate.hash
+++ b/package/swupdate/swupdate.hash
@@ -1,5 +1,5 @@
 # Locally calculated
-sha256  1624e64c007524559481ce948d24842ddae6e7be88f37d5441ffe26c8a2cc72e  swupdate-2026.12.tar.gz
+sha256  ee8f67332fcac8a1f2c6f5bf671d85b8da8d988c806b82beb9e217217a751346  swupdate-2026.12.1.tar.gz
 sha256  4cf04ed34ff0ebbf5c71345b56e6af5093fc17206364cca0ebbae92ef3940683  LICENSES/BSD-1-Clause.txt
 sha256  e27a3e87706b3aa5ff2e50eaafe2e6ed5397fbf2d7679eaf444a6d000518a3a6  LICENSES/BSD-3-Clause.txt
 sha256  0558101984550fa84d1d13c2af11d116c20079d2be58711e8d99cadce7009192  LICENSES/CC0-1.0.txt
diff --git a/package/swupdate/swupdate.mk b/package/swupdate/swupdate.mk
index b16115ca45..57988d90ba 100644
--- a/package/swupdate/swupdate.mk
+++ b/package/swupdate/swupdate.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SWUPDATE_VERSION = 2026.12
+SWUPDATE_VERSION = 2026.12.1
 SWUPDATE_SITE = $(call github,sbabic,swupdate,$(SWUPDATE_VERSION))
 SWUPDATE_LICENSE = GPL-2.0 with OpenSSL exception, GPL-2.0+, LGPL-2.1+, MIT, ISC, BSD-1-Clause, BSD-3-Clause, CC0-1.0, CC-BY-SA-4.0, OFL-1.1
 SWUPDATE_LICENSE_FILES = LICENSES/BSD-1-Clause.txt \
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
