Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0138B606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BUKJslWE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IBNRnPNv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CCAFB613F4;
	Wed,  9 Dec 2026 18:48:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GaB5rfIKHQWa; Wed,  9 Dec 2026 18:48:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BD8926FA70
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796842066;
	b=Gcf6A/XBuXzkXhPwludQOlHHuiXJwz7zgFHc9hKwr7+mXtU08QxORMlZWOPJicR0Edz7
	 plF22EQWJSmakgAMon+WHvaVJcID3tJmWcHPXIp4Ld9FCOFj3fQJmEWLRfg/Kqnv356fb
	 Q/h4SmSBLdw15P7J+YW9QcLNgi6JjrVZuVj+LQHNVt2t1zkwMHxkpnfGfHNUOm+PohGxO
	 8ITsCLzK9aLbdwhGydD4ea71nDBXnMJNC7k6NMcf81TtO0c65mzkrKuN0g07pOI5aK75y
	 sagIjCbixyRMZQcuFaBrBI3h14dRTIN6qFZsf+ogze4Ye2as3N1hVpILKw/wz307pOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842066;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=FhfLWe8lYhn++DePgp20yRyVtMsezUtgh5vMnSC5fOY=;
	b=jOWCnqGQ6XcGmgAwpYr0D8qebm84qiVHjTnqWg8lIPR4fRKQZ8WoJOBHUWLTdHbWN1A3
	 xtg3D3V3/wOWlTTCb04TwVm+ontgCLmcEaRbVxS1AvUr+1RkluBe8bZXabyEBL0L/XbVy
	 uCqjg4gj0r64DAuVYmMBX3Kmb/JCD1OCI876ya0l4EL7iA7zcv+x2eHUXd9RyRtRs38PI
	 pgMRBgfruLT3QCrP2fvqYmeiGKpr3JCalatq8nsbL23oTmR4353YfC1RVWBGcjOuuTING
	 o1bc9ToTQe3qUACdLh3NjwgYH3+YCgaIZ1FoHpslOrPjj3s8FGy+tPM3Sc9+YUuW3Cg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796842066;
	bh=FhfLWe8lYhn++DePgp20yRyVtMsezUtgh5vMnSC5fOY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BUKJslWEN/Xix+i+ygEgp/7gT/wtdTU2XwDJkAryQ92J8EIv6wtlA8FYCcic773xA
	 E1IXvl/l9ZM5B99zImt7JzOMVYej1De5OVuI68Mja4pwisezmOxePEC0wwaebckbAy
	 iZXG/hhSiR8/ZWwIMynTDlacne0H0+2bL1b/zHsRRmTlm+PfXugm5o07vEUaY7xoWP
	 GAOVH0Fu4SGfPhoKVbw1ENpDLDeew3nmd5wxtoPM0/XUekg/qufr0yWWetVGJoBKg3
	 0XgjGGtdHztO4AfDhjX9yJpolMNHc9F+5KusNF3z3PbxxPQ82n6Mly9cThTYeI6+uH
	 aBwXll8aq0JlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BD8926FA70;
	Wed,  9 Dec 2026 18:47:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CE3C347A
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B454E40167
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tGfUuJFLpww0 for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:47:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DD39440390
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=IBNRnPNv
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DD39440390
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:30 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bMhKxZK6z2DgZbMhKx8XhI; Wed, 09 Dec 2026 19:47:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796842047; bh=GDq0uzRi9QNMalawOrxskX3l1hqK7E/raZQyzDISOsw=;
 h=From:To:Subject:Date:MIME-Version;
 b=IBNRnPNvebnCY4N7xIZfgs2ibBcxnMD5643ZtPLCnJkYRfkxzwAyi++qF4dpWcZfL
 liK+42Kk1b6YvS9R0f2kf0vK8zOMnxgwKLw+Hdf+13k/yEk237f2tMm77Vp+XAA2Nm
 4KjMV421uEp6QSV8Gd0pfjLeJ5qQB9VW5ZWLCpLox4B+fGErEcPP6XcSq7VYr+2m3M
 2u+vf+EAZRO5wLi2eX8vpwCr1xLzmN5MOxKPypcxisMBr3s2/NWl+96jLz0hjfWqzQ
 vhBIiCNNYmc1pq38BcZvyY0QYAoUdlai926VsvEKHf4/u6RSruGqxaZIe381LTcp08
 3p9yUZGsatjkQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Christian Stewart <christian@aperture.us>
Date: Wed,  9 Dec 2026 19:47:25 +0100
Message-ID: <20261209184726.16060-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209184726.16060-1-giulio.benetti@benettiengineering.com>
References: <20261209184726.16060-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfA0y+uzbfJQAW2qkytwls28lDqu57eOncTFUeY9Mrm3U+jyKEZsN5O8aYLLX3G2wDtUx+i/HOsAF5w5Td1o15jpQ83uaoZe48NHJbCqH8RPAN64Al+Uc
 7X5iQXYIlXzj0qR38Pb3i4ozBaDn1G9MdCgwOhIsF5s61+NsH58Rzo1Mw5+QPqv/zDA12aUIA6s2uHR0PmzjHGVT+SYzkuC2QYRsDK0DrvJxLL2Tlhm1/6//
 RnqMfj5aP79hjU60xJqVipETLi6f4MJ3uH2oRWd1k4C8RzTCpFJTNGCcRdTE5wlS3rkMozc951gf9yGMkM7TTw==
Subject: [Buildroot] [PATCH 2/2] package/batman-adv: fix build with Linux
 6.1.193+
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

Linux 6.1.193 backported commit 39ced19b9e60 ("lib/vsprintf: split
out sprintf() and friends"), so <linux/kernel.h> now includes
<linux/sprintf.h>. The batman-adv compat sprintf.h only uses the real
header from Linux 6.6, otherwise it includes <linux/kernel.h>, which
includes the compat sprintf.h again, already guarded, so snprintf()
ends up undeclared:

bridge_loop_avoidance.c:466:9: error: implicit declaration of function 'snprintf' [-Wimplicit-function-declaration]

Backport the upstream fix, adjusted to 6.1.193: upstream enables the
real header from 6.1.118, but 6.1.118 to 6.1.192 do not provide it.

Fixes:
https://autobuild.buildroot.org/results/a75/a75d0ab6028c63abe31426b7c477ef1fbd56f248

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...pat-Use-sprintf.h-with-Linux-6.1.193.patch | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 package/batman-adv/0001-batman-adv-compat-Use-sprintf.h-with-Linux-6.1.193.patch

diff --git a/package/batman-adv/0001-batman-adv-compat-Use-sprintf.h-with-Linux-6.1.193.patch b/package/batman-adv/0001-batman-adv-compat-Use-sprintf.h-with-Linux-6.1.193.patch
new file mode 100644
index 0000000000..0707e6ad2d
--- /dev/null
+++ b/package/batman-adv/0001-batman-adv-compat-Use-sprintf.h-with-Linux-6.1.193.patch
@@ -0,0 +1,33 @@
+From 98aa628bd463f798db4b4764df433298914060fa Mon Sep 17 00:00:00 2001
+From: Sven Eckelmann <sven@narfation.org>
+Date: Fri, 4 Dec 2026 08:57:19 +0100
+Subject: [PATCH] batman-adv: compat: Use sprintf.h with Linux 6.1.193
+
+The commit 817703c8a80f ("lib/vsprintf: split out sprintf() and friends")
+introduced the linux/sprintf.h include and in this process broke the
+batman-adv build because it only expects this header file with Linux 6.6.
+
+Signed-off-by: Sven Eckelmann <sven@narfation.org>
+
+Upstream: https://git.open-mesh.org/batman-adv.git/commit/?id=f01dcf1853256f8b82b8bcf88a63037bc2822cd1
+[Giulio: use 6.1.193 instead of 6.1.118, Linux 6.1.118 to 6.1.192 do
+ not provide linux/sprintf.h]
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ compat-include/linux/sprintf.h | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/compat-include/linux/sprintf.h b/compat-include/linux/sprintf.h
+index 40399b7..dcf5958 100644
+--- a/compat-include/linux/sprintf.h
++++ b/compat-include/linux/sprintf.h
+@@ -4,7 +4,8 @@
+ #define _NET_BATMAN_ADV_COMPAT_LINUX_SPRINTF_H_
+ 
+ #include <linux/version.h>
+-#if LINUX_VERSION_IS_GEQ(6, 6, 0)
++#if LINUX_VERSION_IS_GEQ(6, 6, 0) || \
++    (LINUX_VERSION_IS_GEQ(6, 1, 193) && LINUX_VERSION_IS_LESS(6, 2, 0))
+ #include_next <linux/sprintf.h>
+ #else
+ #include <linux/kernel.h>
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
