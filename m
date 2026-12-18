Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AAE606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 20:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qbpAjcUK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=G3XhXkxy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBE6D61022;
	Fri, 18 Dec 2026 20:48:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x_uJ2p_9wO-w; Fri, 18 Dec 2026 20:48:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8CFB16103A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797626917;
	b=BbxuSEwAEVk5/LV6zAU5qri1aeRSvLXy/lz0BZi4i+giIksZKIdJnuv1QCRfhaAXcKUC
	 PyKzqij/rEXAeYlkJVcrl9R3Jdyo2OEgvmPWfLIOdPhOUSEDxkKdusLBAxnyAZCmN+b5r
	 R902wL7tFp9eKl/xcVCtJXMkGPG5sta9VsQILn2hRNhC2z3vQi+fIGefKo8YvGqvhmRD2
	 Omv9wadiummo8rQuyaOITf/dg28skiQkgELDTW885AHICBcYS+ziVCq5ERps5COWysCio
	 FPDTgzshcSGz1SSiim8gIrf8pKYwOcjabnDZT3ckl1+QLaPUuE5TRTeg2d+y07wtzUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797626917;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=4Yv9m5z/OX7ZSYZzOLPYAgWpZ5iS7+FbE69xIccH42A=;
	b=ZOWTdr4N9aUA09cBIGEuq+Mc1l1hIZU9Qwk+AlS1186fJoNk9N3kLJW98Tv3RNft188V
	 XF/mr3JVbb7p50QrDmkMoT5Co1fojYM4lEyL51iyD2KIa+5xTGBy3Ztyko4JBWGvALJdE
	 Ru129X3NWAcSkbHZ3ZQJx1FrcpsFYgglV+7Hwgn2PCUQgtRWoZcmK40LVrCHx5rcc4W96
	 Sf/5zidgMcsgoWF7shlkKZFm3t4tX36ffewZ9wGRnNqf/5Am4MerQSf+G0SWkSiUxz6RQ
	 wG7VnmYO35blA0CJYRi3U2lWBk7S4yQPvsv0w27w4MJ1FK/6eEjeq5CzTl6OMHV0Lng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797626917;
	bh=4Yv9m5z/OX7ZSYZzOLPYAgWpZ5iS7+FbE69xIccH42A=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qbpAjcUKJIdK8b+BVaiyIpCj1BrHSOwstjYC9U52H5DZoPPzlD/wKAEfI/bB/Cc4d
	 efCxasT9iwnWYeVHTpNc4nBBYV0NStmilmONj5vevYPMAOjnwz7nQqaL2Rr/BVkqFq
	 u2cyY494jzBXPL7iByTzvBCZ6OzDGijl1BGiERElDt3IAntCOyrhHeG/vfTWWcpi56
	 QIGNvd8Qsl54tJuuMoQuOPuW88BDnfAU/vedULUF48CvhVYSNkuuk9zX3zTmDAGPnY
	 wzi8Zfrtygiy89WQ2RE/s2BouLKU+/muM8xNdV6y/hAWy5xPqd4izHGa9kZ0G4arWt
	 R/ZgkF22GY19w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8CFB16103A;
	Fri, 18 Dec 2026 20:48:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F0DC311
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:48:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E9FB640B4C
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:48:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wEDae75MojnQ for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 20:48:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5928240B59
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.177
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.177;
 helo=smtpcmd15177.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=G3XhXkxy
Received: from smtpcmd15177.aruba.it (smtpcmd15177.aruba.it [62.149.156.177])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5928240B59
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:48:27 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id eesKxje3r75O9eesLxeKNr; Fri, 18 Dec 2026 21:48:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797626905; bh=L6oi21iDO27wPO0eLPLsXlDbj6biDpDGkD3sbD8Lyhw=;
 h=From:To:Subject:Date:MIME-Version;
 b=G3XhXkxyB5lrrjWdIzFPnq5cMvMJchZqd1Ocof2Xph+dKCMZcsJn9yy6mz7Azp5Si
 e7fc9Jzyt2kUgeySvoumPgDNk9eFxqqjXW1IyHxc2QGrHjpkPM3nM3AfBYR6TIkXKs
 BD0zUk6sjkYd72jiFQNkuk1rsZuLWi0FW8Y6WDLGhhOgePmsMor6KEoE+xJs3LSiIX
 7mX/KEPy5pJ/odOqipKx2ZEecndHQovVUGROyxU4yFMHd+lUWeZKbB+DuxceD5zyhX
 3gnPbQEvkFL5WWSftCuzhvbD14Dff+q1OE3XV4S04CsysyhOGrwzuoK1z3XHrTFPuF
 pa2ii7sPLfZ2w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Fri, 18 Dec 2026 21:48:22 +0100
Message-ID: <20261218204824.1256579-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218204824.1256579-1-giulio.benetti@benettiengineering.com>
References: <20261218204824.1256579-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAoyES5p1i98t84DdkODRQWVRABlxRgRoGXilc72MU0p8DDTUbVImFAwwXkjaXZW3QBl4IDUqPVwn1jv/UrcR3KQRaIiU9F65jtGJvoq1yAJt0e1fa8f
 oDN3sfSouMLYc+E69TdI2dH78vtsLBpGPeZJIRry8MUebm46xa9HmNaEVeovhcCUop9vo2QzzMzz62bg/YauVVPKGYz+uT1VYpYuIHMURn2cEc6QvWrNZeqD
 MIihHOCnTKpFQY5TJUkUXv2ggrTBWRwX7I6GCP22Ra0=
Subject: [Buildroot] [PATCH 2/4] package/nvme: bump to version 2.17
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

nvme-cli 2.17 requires libnvme >= 1.17.

The 2.x series is now in maintenance mode (bug fixes only), while
development continues on 3.x.

Since 2.16, util/table.c uses reallocarray(), which is only available
since glibc 2.26, so linking fails with older glibc versions. Add a
backport of the upstream fallback implementation.

Release notes:
https://github.com/linux-nvme/nvme-cli/releases/tag/v2.16
https://github.com/linux-nvme/nvme-cli/releases/tag/v2.17

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...fallback-reallocarray-implementation.patch | 74 +++++++++++++++++++
 package/nvme/nvme.hash                        |  2 +-
 package/nvme/nvme.mk                          |  2 +-
 3 files changed, 76 insertions(+), 2 deletions(-)
 create mode 100644 package/nvme/0001-table-add-fallback-reallocarray-implementation.patch

diff --git a/package/nvme/0001-table-add-fallback-reallocarray-implementation.patch b/package/nvme/0001-table-add-fallback-reallocarray-implementation.patch
new file mode 100644
index 0000000000..4aef9f9cda
--- /dev/null
+++ b/package/nvme/0001-table-add-fallback-reallocarray-implementation.patch
@@ -0,0 +1,74 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 18 Dec 2026 20:28:47 +0100
+Subject: [PATCH] table: add fallback reallocarray implementation
+
+reallocarray() is only available since glibc 2.26, so with older
+glibc versions linking nvme fails with:
+
+  table.c:(.text+0x5b0): undefined reference to `reallocarray'
+
+In case reallocarray is not available provide an open-coded version.
+
+The detection is done with -D_GNU_SOURCE, as the actual build, so
+that the fallback is not built when <stdlib.h> already declares
+reallocarray().
+
+This is a backport of upstream commits 8799bcfb99 ("table: add fallback
+reallocarray implemenation") and 820cf2ee09 ("meson: pass -D_GNU_SOURCE
+to reallocarray detection"), squashed and adapted to nvme-cli 2.17,
+where the config.h macros use the HAVE_ prefix.
+
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Upstream: https://github.com/linux-nvme/nvme-cli/commit/8799bcfb999456aefa063163dc2323ef191d9be1
+Upstream: https://github.com/linux-nvme/nvme-cli/commit/820cf2ee09bb223dae5bb62646a20d8cf286da6a
+---
+ meson.build  |  9 +++++++++
+ util/table.c | 14 ++++++++++++++
+ 2 files changed, 23 insertions(+)
+
+diff --git a/meson.build b/meson.build
+index be6fc43..5789cc7 100644
+--- a/meson.build
++++ b/meson.build
+@@ -191,6 +191,15 @@ conf.set(
+     description: 'Does struct tm have a tm_gmtoff field?'
+ )
+ 
++conf.set10(
++    'HAVE_REALLOCARRAY',
++    cc.has_function(
++       'reallocarray',
++       prefix : '#include <stdlib.h>',
++       args : '-D_GNU_SOURCE'),
++    description: 'Is reallocarray available',
++)
++
+ if cc.has_function_attribute('fallthrough')
+   conf.set('fallthrough', '__attribute__((__fallthrough__))')
+ else
+diff --git a/util/table.c b/util/table.c
+index 76366b9..9ca4221 100644
+--- a/util/table.c
++++ b/util/table.c
+@@ -22,6 +22,20 @@
+ 
+ #include "table.h"
+ 
++#if !HAVE_REALLOCARRAY
++#include <stdint.h>
++
++static void *reallocarray(void *ptr, size_t nmemb, size_t size)
++{
++	if (nmemb != 0 && size > SIZE_MAX / nmemb) {
++		errno = ENOMEM;
++		return NULL;
++	}
++
++	return realloc(ptr, nmemb * size);
++}
++#endif
++
+ static int table_get_value_width(struct value *v)
+ {
+ 	char buf[64];
diff --git a/package/nvme/nvme.hash b/package/nvme/nvme.hash
index c6fb9c9aa8..308197c26f 100644
--- a/package/nvme/nvme.hash
+++ b/package/nvme/nvme.hash
@@ -1,3 +1,3 @@
 # Locally computed:
-sha256  93282c426f22dd1ea6d172dec8af043c4e9ff80189becfbbb5378fe1ca0a74ad  nvme-2.15.tar.gz
+sha256  694d186fb8519d19d5e793843f896c7dad8ea019a13cf9b9c19a977ccdfad94b  nvme-2.17.tar.gz
 sha256  a45d0bb572ed792ed34627a72621834b3ba92aab6e2cc4e04301dee7a728d753  LICENSE
diff --git a/package/nvme/nvme.mk b/package/nvme/nvme.mk
index 9f2b086d2a..0d02dfc07c 100644
--- a/package/nvme/nvme.mk
+++ b/package/nvme/nvme.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-NVME_VERSION = 2.15
+NVME_VERSION = 2.17
 NVME_SITE = $(call github,linux-nvme,nvme-cli,v$(NVME_VERSION))
 NVME_LICENSE = GPL-2.0+
 NVME_LICENSE_FILES = LICENSE
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
