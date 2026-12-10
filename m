Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D20606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 18:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=g2M7Zdmj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=MEA3z1ag
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D7FB860AFC;
	Thu, 10 Dec 2026 18:57:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XfgT8gUcWv2Y; Thu, 10 Dec 2026 18:57:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A5E9760B44
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796929051;
	b=gPmDA/5QnJu8yUBD/mpuOCzIzwkWr6+cRYtWYlzT71zq7PcjphRhQV4aUMf31rBUMxyZ
	 Fbl/ZeRDRiNmgyh26VBB9dYUZZlNUXztzwsi3S2a2SIME+JwdTcVndYFbcLmEBIVrx7AB
	 mN5AAD1zC60T8uCLBdep6abouLnB4flz+n8Ru+d81BNAG6vV7/9fbKU+rDI3PqCNwbEEa
	 GYZz15hIJ+3xTEK+S92KFoZW7gAdg7Uyki0zScHXHRJwE1d4DJLK18fLNpHsUXThLURQQ
	 tEuQi5ns/i+vuEUN6S+3ayRDHJ9qJ+dppxXsc5VfyZRE/ZKUj396h1ENY5UUbC1JJ8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796929051;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=q/y0H4g+cXIqIR8O1VWo6X/ojgOLTAwqqKVIB9zG7a4=;
	b=HjuVEHsRn3y2IH2I3daV2JM6Id3KdTNZsCZGlIz4i0o3k5hql+tEiE1nxvKbDRsUqwE1
	 WBJI7DTuv8x+p9QVm2cUE6I2uX6q9ZZFe/6G7m0SKaB7+/RIfyKk0bZhw5G1jP+uWa9ZZ
	 TIvuIJ7Scnu6SrPgQDutNxqDTjbAt67NHD51b6AjgqTKdYQ5rtgA+tknStN+RTxFsl6Q0
	 cagOFfOEYc91L1cBcCjaCAY9CovPAW5P+cc5r2gKQW9KJ8L8pMUFMp/KlCP6UOvZ3rsks
	 MJqFwDa+r1Suoyb/B3ULLNmMi4vWsgduUXl9nYfKKkc33AJaXLXkFJWN/xCRv+v1owA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796929051;
	bh=q/y0H4g+cXIqIR8O1VWo6X/ojgOLTAwqqKVIB9zG7a4=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=g2M7Zdmj0KLY3zQnHKtRQBArr2Sfpcm0GkBWN5g3uaHGooLYPVP4M/geS0RIdaZN3
	 m4W3I6vwMXz5OwK6qy9dyOakTcFnVsxpyBLCCYECC1P3FuSJa+4rerOFUi2OBzWWLF
	 GLlK861MHHMLVu8kL43AIdI3QVTU4u6hcC9urxCB2vZijw59ZRueJx/ALpC7T/k7jf
	 DWJHHh3bbSjUAfE5BCw1Muy8ktwOfxFmHAyA3YhmtVJoL0iRvRVobFMBh1kArvdRgJ
	 ZGsxJg2R7jDthc8NBbilKTruX0pf4RzDMgDB6IHQVQSojlS/ZksTNYeJqZyAgE+RHK
	 bFpJH5NvMMAog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5E9760B44;
	Thu, 10 Dec 2026 18:57:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B221D426
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:57:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A405640C5A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:57:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wPun4gjWOQiw for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 18:57:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3AFA640C55
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=MEA3z1ag
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3AFA640C55
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:57:27 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c55ceef2408so23838766b.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796929046; x=1797533846; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=u8VtMLMVGiFaZ5ZFF2pOUMv+FZwabH6m6eS+N40irFs=;
 b=MEA3z1agt3ZW9kqGaq1y955I5FtBOzbBWpt6GlabeYgGwiznP0PukN8pRNHQORICKR
 Rdahi+D6uQIu7aWN8I7+Leq0NY0bEElgnP1PjNUZw2KdtzjWiI6x7tPDJkLzDA24/IHT
 4nTquj36fTQNmZWulk5D/+zFw/FJcXT8CTGFPiAnay/BV+/lcfrNlv9+cpoExVSAaSF9
 WYAOSxJUPBBgOhg49+xyXNiP00MtOX0TEWQe7pfseqZLwmADt325z553ZvNXfmkgMX44
 1pkHk+EdrxRRvdi3IeDxb+yZBiCRXjYGaPNQQtz7gzOiNhLhnm51w77TG6aTYDvY+oz6
 gxxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796929046; x=1797533846;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=u8VtMLMVGiFaZ5ZFF2pOUMv+FZwabH6m6eS+N40irFs=;
 b=IfOsCxzTUV5Ib96+A9cqvgPW0kb3S8Hnr6znLxJ+RW9e1FSX5XuY3JWXE3OXHF7zVr
 poM5KjBoLiZsCg/FZDrRf28veUFsJJaP3UwcSxxGkhL6VOMtayLC0/uAxk8FTHunNrjn
 tk5WmCtsisCfY3mDCStDFMGh3GTLe41SGvWZn+EXBnumDO+cyf/dehJhqFOW5ibpHtZ4
 wdQlfqqnmRtW921AvmRqnEedeDoBWqWOjULEtWvew+bofftdgv6P59ySgYhgM5VZ2d2i
 iSsf58piHDOSuxFs1FbaIM93wpHfXbmKDrqtSMqZb1Ky0iedQopnLQeiPRIU+z/j+N63
 mFFA==
X-Gm-Message-State: APuU4Z/ILaeN2KSNP21GSkEaAN/fSnVOJ2m6kwgAaSKnkbqHMzo2LEYA
 pdHDiEoXQumWl5zxuKDuB3ORph5DnfOoJ2f3InNVFTSPnwlRe/fp5nLjTEP1qw==
X-Gm-Gg: AZFdTZfhr0axMY/u9qCov1ZNWyrw733FzDtWbH/zScG+YrkFFm4e2NkEzb5mJ4eAjPH
 ksiNy3ySFFjV6SV/ekd/KS9I8lV/5AQCsP+s/2Qudswl6qJl5EnCscnaHT06rrRhu9+e7MiTwDw
 kNT6sspOmX51xWCkW+ftRJ/hk3yulY6NiUjceAlnHMcSWlYKIhg4phOhDeouAhmum+urYFPfK4t
 +1Kp+sq6n2X4MSSfbKOiG5OxxvQ3ojZ2QhKdOdsBbLwplqJYxUBLpkecEdKWZ0O2zMx3xmhTHIa
 CmO4+FMXwB9QygWhk1xslSGmh83hQ2FUvh9gR15c0C5oal0/7oQCsouwDw5AFCNSNdi1I65Nikm
 nOAS7Z082j/LASXp+e7XAD4daI7QlSbJpxtNGluxVfQFmePTqSt9e3m5HLOo3ZF+tKup7VsLex0
 A86anxXyWTRPqfBvu7uFTSd+/zU03pb3+t42AEKPaoVJXdmERojADeeVFf6cOntoQPGGX1yrChi
 sB0WUCBsg+7XRIeZjLff94tNut30pQD/HYlxlg//BxOE2tjmgxMxakZCRTiLvrQelsrCVGk/hTA
 x6LH8THdnnDyY3d03pZVpi1aLeMtKqYt0rYY5BOAp4BRRttD3kZwcZKKm7/yNoQKi+CLnc7xy1Y
 hes1aMj68
X-Received: by 2002:a17:907:3d94:b0:c52:750d:881c with SMTP id
 a640c23a62f3a-c55d120eb4dmr8125666b.42.1796929045530; 
 Thu, 10 Dec 2026 10:57:25 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0bc66desm5124366b.71.2026.12.10.10.57.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 10:57:25 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 19:57:23 +0100
Message-Id: <20261210185723.3478021-2-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210185723.3478021-1-yegorslists@googlemail.com>
References: <20261210185723.3478021-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/swupdate: security bump to version
 2026.12
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Besides new features (Mender and ThingsBoard support in suricatta,
mcumgr handler, libwebsockets web server backend, mbedTLS 4.x
support, ...), this release has security fixes without advisories:

- archive handler: do not extract outside the destination path
- file names cannot leave the temporary directory
- postfailure scripts only run if the SWU was verified
- weak digest algorithms are rejected (OpenSSL, mbedTLS, wolfSSL)
- Mongoose: digest authentication replay, cross-origin requests,
  multipart parser
- notifications are only accepted from SWUpdate's processes
- xz: the memory of the decompressor is limited
- delta: Content-Range is validated, chunks are verified before
  decompressing

The three advisories listed in the release notes were already fixed in
2026.05.2.

The project is now licensed under GPL-2.0 with a generic OpenSSL
exception, so update the license and add the new license file.

The new CONFIG_SELINUX needs libselinux. Like for the other optional
libraries, Makefile.deps sets HAVE_LIBSELINUX=y if it is not passed, so
pass it and add the dependency.

The bundled mongoose is now version 7.24, update the comment, which
still mentioned 6.16.

The digest authentication nonces now use getrandom(), which glibc
provides since 2.25 only. Add a patch, sent upstream, that reads
/dev/urandom with older glibc versions.

Without TMPDIR, swupdate now uses /run/swupdate if it exists and is
writable. Buildroot doesn't create it, so /tmp is still used.

Release notes:
https://github.com/sbabic/swupdate/releases/tag/2026.12

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...1-mongoose-fix-build-with-glibc-2.25.patch | 113 ++++++++++++++++++
 package/swupdate/swupdate.hash                |   3 +-
 package/swupdate/swupdate.mk                  |  14 ++-
 3 files changed, 126 insertions(+), 4 deletions(-)
 create mode 100644 package/swupdate/0001-mongoose-fix-build-with-glibc-2.25.patch

diff --git a/package/swupdate/0001-mongoose-fix-build-with-glibc-2.25.patch b/package/swupdate/0001-mongoose-fix-build-with-glibc-2.25.patch
new file mode 100644
index 0000000000..c83369579b
--- /dev/null
+++ b/package/swupdate/0001-mongoose-fix-build-with-glibc-2.25.patch
@@ -0,0 +1,113 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Thu, 10 Dec 2026 15:30:35 +0100
+Subject: [PATCH] mongoose: fix build with glibc < 2.25
+
+Commit 073d8e46 ("mongoose: track digest auth nonces to prevent replay
+and fail closed") uses getrandom() from <sys/random.h>, which glibc
+only provides since version 2.25, so the build fails with older
+versions:
+
+  mongoose/mongoose_interface.c:20:24: fatal error: sys/random.h: No such file or directory
+
+Read /dev/urandom instead with glibc < 2.25. In both cases, retry on
+EINTR and short reads and keep failing if not enough random bytes can
+be read.
+
+Upstream: https://groups.google.com/g/swupdate/c/kCrZSqGeO-A/m/1hnzlmg5BwAJ
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+Assisted-by: Claude:claude-opus-5-5
+---
+ mongoose/mongoose_interface.c | 55 +++++++++++++++++++++++++++++++++--
+ 1 file changed, 53 insertions(+), 2 deletions(-)
+
+diff --git a/mongoose/mongoose_interface.c b/mongoose/mongoose_interface.c
+index a8f0ac2b..b54de0d1 100644
+--- a/mongoose/mongoose_interface.c
++++ b/mongoose/mongoose_interface.c
+@@ -17,7 +17,6 @@
+ #include <ctype.h>
+ #include <errno.h>
+ #include <time.h>
+-#include <sys/random.h>
+ #include <stdio.h>
+ #include <stdlib.h>
+ #include <string.h>
+@@ -28,6 +27,22 @@
+ 
+ #include <getopt.h>
+ 
++/*
++ * getrandom() and <sys/random.h> are only available since glibc 2.25:
++ * read /dev/urandom with older versions.
++ */
++#if defined(__GLIBC__) && !defined(__UCLIBC__)
++#if !__GLIBC_PREREQ(2, 25)
++#define NO_GETRANDOM
++#endif
++#endif
++
++#ifdef NO_GETRANDOM
++#include <fcntl.h>
++#else
++#include <sys/random.h>
++#endif
++
+ #include <network_ipc.h>
+ #include <webserver_interface.h>
+ #include <parselib.h>
+@@ -244,6 +259,42 @@ static bool digest_nonce_expired(const struct digest_nonce *n, time_t now)
+ 	return now - n->issued >= NONCE_LIFETIME;
+ }
+ 
++/*
++ * Fill buf with random bytes from the kernel. Return 0 on success,
++ * -1 if not enough random bytes can be read.
++ */
++static int get_random_bytes(void *buf, size_t len)
++{
++	unsigned char *p = buf;
++	ssize_t n;
++#ifdef NO_GETRANDOM
++	int fd = open("/dev/urandom", O_RDONLY | O_CLOEXEC);
++
++	if (fd < 0)
++		return -1;
++#endif
++
++	while (len > 0) {
++#ifdef NO_GETRANDOM
++		n = read(fd, p, len);
++#else
++		n = getrandom(p, len, 0);
++#endif
++		if (n < 0 && errno == EINTR)
++			continue;
++		if (n <= 0)
++			break;
++		p += n;
++		len -= (size_t)n;
++	}
++
++#ifdef NO_GETRANDOM
++	close(fd);
++#endif
++
++	return len == 0 ? 0 : -1;
++}
++
+ /*
+  * Create a new random nonce, reusing a free or expired slot,
+  * or the oldest one if the table is full.
+@@ -266,7 +317,7 @@ static const char *digest_nonce_new(void)
+ 			slot = n;
+ 	}
+ 
+-	if (getrandom(rnd, sizeof(rnd), 0) != (ssize_t)sizeof(rnd)) {
++	if (get_random_bytes(rnd, sizeof(rnd)) < 0) {
+ 		ERROR("Cannot generate nonce for digest authentication");
+ 		return NULL;
+ 	}
+-- 
+2.34.1
+
diff --git a/package/swupdate/swupdate.hash b/package/swupdate/swupdate.hash
index d10cb43409..d3912b6e6e 100644
--- a/package/swupdate/swupdate.hash
+++ b/package/swupdate/swupdate.hash
@@ -1,5 +1,5 @@
 # Locally calculated
-sha256  48ee7b4c8a8258c4b4c4c9284c40d3e79c49ef52a4553a69b1a1f6f41207e392  swupdate-2026.05.2.tar.gz
+sha256  1624e64c007524559481ce948d24842ddae6e7be88f37d5441ffe26c8a2cc72e  swupdate-2026.12.tar.gz
 sha256  4cf04ed34ff0ebbf5c71345b56e6af5093fc17206364cca0ebbae92ef3940683  LICENSES/BSD-1-Clause.txt
 sha256  e27a3e87706b3aa5ff2e50eaafe2e6ed5397fbf2d7679eaf444a6d000518a3a6  LICENSES/BSD-3-Clause.txt
 sha256  0558101984550fa84d1d13c2af11d116c20079d2be58711e8d99cadce7009192  LICENSES/CC0-1.0.txt
@@ -8,5 +8,6 @@ sha256  5d51b52a40391a26cbb2accf5dc5d1c165de49a022d9d5efb50b22204d2682ec  LICENS
 sha256  43fd695e9b198a9a4997cc2d02e10d26cae937e2c4930b9eff9c6d349c85cd32  LICENSES/GPL-2.0-or-later.txt
 sha256  f8f41f38133176a6db6c1bd8d7bd1a9c910e3563f1cb7bbe32b05e8b8d3a9c61  LICENSES/ISC.txt
 sha256  dc626520dcd53a22f727af3ee42c770e56c97a64fe3adb063799d8ab032fe551  LICENSES/LGPL-2.1-or-later.txt
+sha256  03240b523abe310b461ba8051a6dfcc7c40b880ebe56b69e8473777454838617  LICENSES/LicenseRef-GPL-2.0-only-WITH-generic-OpenSSL-exception.txt
 sha256  89807acf2309bd285f033404ee78581602f3cd9b819a16ac2f0e5f60ff4a473e  LICENSES/MIT.txt
 sha256  8f2368a292194be10b1223a8875815240a9208bb30785cb13d8849eb6a750fe9  LICENSES/OFL-1.1.txt
diff --git a/package/swupdate/swupdate.mk b/package/swupdate/swupdate.mk
index cf3cb022a2..b16115ca45 100644
--- a/package/swupdate/swupdate.mk
+++ b/package/swupdate/swupdate.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-SWUPDATE_VERSION = 2026.05.2
+SWUPDATE_VERSION = 2026.12
 SWUPDATE_SITE = $(call github,sbabic,swupdate,$(SWUPDATE_VERSION))
-SWUPDATE_LICENSE = GPL-2.0, GPL-2.0+, LGPL-2.1+, MIT, ISC, BSD-1-Clause, BSD-3-Clause, CC0-1.0, CC-BY-SA-4.0, OFL-1.1
+SWUPDATE_LICENSE = GPL-2.0 with OpenSSL exception, GPL-2.0+, LGPL-2.1+, MIT, ISC, BSD-1-Clause, BSD-3-Clause, CC0-1.0, CC-BY-SA-4.0, OFL-1.1
 SWUPDATE_LICENSE_FILES = LICENSES/BSD-1-Clause.txt \
 	LICENSES/BSD-3-Clause.txt \
 	LICENSES/CC0-1.0.txt \
@@ -15,6 +15,7 @@ SWUPDATE_LICENSE_FILES = LICENSES/BSD-1-Clause.txt \
 	LICENSES/GPL-2.0-or-later.txt \
 	LICENSES/ISC.txt \
 	LICENSES/LGPL-2.1-or-later.txt \
+	LICENSES/LicenseRef-GPL-2.0-only-WITH-generic-OpenSSL-exception.txt \
 	LICENSES/MIT.txt \
 	LICENSES/OFL-1.1.txt
 SWUPDATE_INSTALL_STAGING = YES
@@ -28,7 +29,7 @@ SWUPDATE_MAKE_ENV = CC="$(TARGET_CC)" LD="$(TARGET_CC)" SKIP_STRIP=y
 # we don't package EFI Boot Guard/libebgenv
 SWUPDATE_MAKE_ENV += HAVE_LIBEBGENV=n
 
-# swupdate bundles its own version of mongoose (version 6.16)
+# swupdate bundles its own version of mongoose (version 7.24)
 
 ifeq ($(BR2_PACKAGE_E2FSPROGS),y)
 SWUPDATE_DEPENDENCIES += e2fsprogs
@@ -82,6 +83,13 @@ else
 SWUPDATE_MAKE_ENV += HAVE_GPGME=n
 endif
 
+ifeq ($(BR2_PACKAGE_LIBSELINUX),y)
+SWUPDATE_DEPENDENCIES += libselinux
+SWUPDATE_MAKE_ENV += HAVE_LIBSELINUX=y
+else
+SWUPDATE_MAKE_ENV += HAVE_LIBSELINUX=n
+endif
+
 ifeq ($(BR2_PACKAGE_LIBURIPARSER),y)
 SWUPDATE_DEPENDENCIES += liburiparser
 SWUPDATE_MAKE_ENV += HAVE_URIPARSER=y
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
