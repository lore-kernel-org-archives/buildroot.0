Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30889606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IvQBBF2g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bNz8cWrq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0B92640BC0;
	Wed, 23 Dec 2026 21:52:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kWlt9PXy00Xg; Wed, 23 Dec 2026 21:52:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0E62040BF4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062722;
	b=b8ovlN0mmJjy2li9QEXfQDkx2oIL7VVOG3YxGLK45UOnrH+SGngpx4DgibozAhe0e9fy
	 umZR8p/kqdL8aQcual942eC/sVkdpq9pCwgO7lfZap8jVerpws0/g81nXb9CGIvh969Yj
	 QSMrlCPr/5UkWPosblH8l+e5E9+dJ9Bx3j3P4G/EB8InPbynu8lcUIJz59zJQ1iyfGb9L
	 0A8p1b+wavNJyJrsu+/QIOANGMnWWa1ImzF9NmU8NnLOie1RgLKgbivenu46071bYo/W4
	 3dQzwIR1ay9G1pM1yRCmpxNqqP1Dt2r3iEIhU9w/IN4hz/Nhv338un6Kd8PMNiW92bw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062722;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Y/N0waWppPzagD48Bptngt0Cnjwd9JN8qqkQy7X5Erw=;
	b=M3ifJ7JadUHZQ64hePNCVF8KgVoctuTiXUELFXZlur4hsrVuA6XXQk8nX3Kn01fr+ksy
	 q+1BYsGsUtJM8tcOf5vKn+8fblnw+s8a/yUH+jtZ2wtx7vrV/bDZoanqcWa0U68PRL1ma
	 FaTIJYfFviMT9MyA1c35s+NAT/mJpN5sM96f+uqsi0f/cBeUwlZ3mUh11nXHaTL3jR5B0
	 1xUXkmKbgIYd3r4q43Ufj67V9mqTAHxkhBEk/zcrS+b237gf6q+dsyOjJoa1gTtf93qWp
	 ucf6ss7riV4gAGNca5/4OMy6osiplmTVee36vj/6xzIkNkVRi9WkqUEojzPQ2KbvpdA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bNz8cWrq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062722;
	bh=Y/N0waWppPzagD48Bptngt0Cnjwd9JN8qqkQy7X5Erw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IvQBBF2gF9HjjdPLz64ZC+9iMePT7JBCS+L2PNBgxtYUsrqrUgm6o4cQ1JVri5tWo
	 /jIgcFQYqylgGRyaAUTkBf/d9H/aUqXtsX7uMy1vWrGkq+Zg4ptMzVrOan/nHs3Sfz
	 AWfkc8J40S5Rvx/ek3iiB5jls+vn4IbEprj2+Jve8bB/J+XNdVf5WPCC9ynMeDrXD7
	 eopzzXzNuJcsL9MDz0hktqPOCB9DNG/yFClWINRzOZSGv8z6W9r/d8KUgsCNwL5nNw
	 SrDWx/3fOgYs7IKxDbBtGuLFWXAfn5LMAV2qhTO/dXp6at18togXOxpljp6YLhb76f
	 Zac2Hs1vH6/vw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0E62040BF4;
	Wed, 23 Dec 2026 21:52:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E26D11A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D408740B87
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hUzLvr0OFnOo for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:51:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 961C840B7C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bNz8cWrq
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 961C840B7C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:53 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUFTxpew9kTaPgUFVxQkd6; Wed, 23 Dec 2026 22:51:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062713; bh=1FhHcK6K8UWX7S7NAzhlEV/JniksK3ZkJ8rXcCqOL9I=;
 h=From:To:Subject:Date:MIME-Version;
 b=bNz8cWrqMtxymebD6b7D77P/TEZiq8StpVAgDpZJk8RbdpO6t1wUNCAnuxIN1WTqY
 Puk58s+EnopauKKIOl8bzyyf38nJ4gxdYoF+IXt1msMgqS8fOOIREcOEeCgXzN9tGZ
 HXqJcGHEN/aICJtlw6QsncEAzwfg5UTJVvk5ekSM17K+eEILt16aa2iFXi1wElMahE
 2G7CjmHVE4V6tWyYz7A2u8VqQuevDVp6Frvl3KArHRwOawKvqDqeEVX4XNTnh+uku0
 fxE1FJJjQ69J2KLSI0U738cEGEa79t93WFpZRC5C2/XTqw/EbdMX9V2wyeT6K0KEXO
 VZ65qQevM0o1w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Karoly Kasza <kaszak@gmail.com>
Date: Wed, 23 Dec 2026 22:51:48 +0100
Message-ID: <27acfb843b8f34f21ce13e064a324b362c90886e.1798062664.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCGQpFozNRSqn+/nTQpWNvocNVIkdQy6CUo6Ef0FSNKvC5A8yny3SOuVrGhBr7aGt96FeucjA2J0H5cjIIyjXEhl/JAYva849fzQULkENbb4pQMK6jyj
 a3GluMJgZChiA8m/kh5T3eRUXBV31xJ5eYvGoo3xNINhDBK2z6y0Rzb5Wd8Nyl4uwTkcWq+kXNmxXNA5CnmBlI5wn/N+fjlzF5Dmqv+wZ28AldOUp9uLE8Jl
 AUJ6X9BCar39tjrtPAJ4bw==
Subject: [Buildroot] [PATCH 10/10] package/openvmtools: fix build with musl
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

On musl, strerror_r() returns an int even with _GNU_SOURCE. Use
the POSIX return value to decide whether to return the supplied
buffer or fall back to strerror().

This exposes a second failure because musl provides neither
res_ninit() nor res_nclose(). Check for both declarations and
skip resolver data collection when they are missing. Interface
and routing information are still collected.

Fixes:
https://autobuild.buildroot.org/results/5354ddb41ad62add1ac1b99f672509b731c8325e

Fixes: d006737faa8b ("package/openvmtools: use libtirpc when toolchain has no native RPC")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...six-handle-POSIX-strerror_r-on-Linux.patch | 35 +++++++++++++
 ...o-check-for-res_ninit-and-res_nclose.patch | 49 +++++++++++++++++++
 2 files changed, 84 insertions(+)
 create mode 100644 package/openvmtools/0012-errPosix-handle-POSIX-strerror_r-on-Linux.patch
 create mode 100644 package/openvmtools/0013-nicInfo-check-for-res_ninit-and-res_nclose.patch

diff --git a/package/openvmtools/0012-errPosix-handle-POSIX-strerror_r-on-Linux.patch b/package/openvmtools/0012-errPosix-handle-POSIX-strerror_r-on-Linux.patch
new file mode 100644
index 0000000000..e33b60ae5b
--- /dev/null
+++ b/package/openvmtools/0012-errPosix-handle-POSIX-strerror_r-on-Linux.patch
@@ -0,0 +1,35 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 13:21:44 +0100
+Subject: [PATCH] errPosix: handle POSIX strerror_r on Linux
+
+Defining _GNU_SOURCE does not change the return type of strerror_r
+on musl. Only use the GNU variant on glibc. For the POSIX variant,
+return the supplied buffer on success and fall back to strerror on
+failure.
+
+Upstream: https://github.com/vmware/open-vm-tools/pull/822
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ lib/err/errPosix.c | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/lib/err/errPosix.c b/lib/err/errPosix.c
+index c81b4c1..c59c413 100644
+--- a/lib/err/errPosix.c
++++ b/lib/err/errPosix.c
+@@ -63,8 +63,10 @@ ErrErrno2String(Err_Number errorNumber, // IN
+ {
+    char *p;
+ 
+-#if defined(__linux__) && !defined(__ANDROID__)
++#if defined(__linux__) && defined(__GLIBC__)
+    p = strerror_r(errorNumber, buf, bufSize);
++#elif defined(__linux__) && !defined(__ANDROID__)
++   p = strerror_r(errorNumber, buf, bufSize) == 0 ? buf : strerror(errorNumber);
+ #else
+    p = strerror(errorNumber);
+ #endif
+-- 
+2.47.3
+
diff --git a/package/openvmtools/0013-nicInfo-check-for-res_ninit-and-res_nclose.patch b/package/openvmtools/0013-nicInfo-check-for-res_ninit-and-res_nclose.patch
new file mode 100644
index 0000000000..98d80edc29
--- /dev/null
+++ b/package/openvmtools/0013-nicInfo-check-for-res_ninit-and-res_nclose.patch
@@ -0,0 +1,49 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 22:22:46 +0100
+Subject: [PATCH] nicInfo: check for res_ninit and res_nclose
+
+musl lacks the per-state resolver API. Use the existing USE_RESOLVE
+guard to skip collecting resolver details when these interfaces are
+missing. Keep collecting interface and routing information.
+
+Check declarations with resolv.h included since glibc can redirect
+these names to internal symbols.
+
+Upstream: https://github.com/vmware/open-vm-tools/pull/822
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ configure.ac               | 1 +
+ lib/nicInfo/nicInfoPosix.c | 4 ++++
+ 2 files changed, 5 insertions(+)
+
+diff --git a/configure.ac b/configure.ac
+index 342a221..4eb0736 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -1153,6 +1153,7 @@ AC_CHECK_FUNCS(
+ AC_CHECK_FUNCS([ecvt])
+ AC_CHECK_FUNCS([fcvt])
+ AC_CHECK_FUNCS([getifaddrs getauxval issetugid __secure_getenv])
++AC_CHECK_DECLS([res_ninit, res_nclose], [], [], [[#include <resolv.h>]])
+ 
+ AC_CHECK_FUNC([mkdtemp], [have_mkdtemp=yes])
+ 
+diff --git a/lib/nicInfo/nicInfoPosix.c b/lib/nicInfo/nicInfoPosix.c
+index a387e37..61065e5 100644
+--- a/lib/nicInfo/nicInfoPosix.c
++++ b/lib/nicInfo/nicInfoPosix.c
+@@ -66,6 +66,10 @@
+ #include <arpa/nameser.h>
+ #include <resolv.h>
+ 
++#if !HAVE_DECL_RES_NINIT || !HAVE_DECL_RES_NCLOSE
++# undef USE_RESOLVE
++#endif
++
+ #ifdef __linux__
+ #   include <net/if.h>
+ #endif
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
