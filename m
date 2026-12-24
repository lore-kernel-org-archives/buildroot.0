Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C97C606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hq7S7sYx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GsACYvQl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DBF5060718;
	Thu, 24 Dec 2026 18:00:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rmYE2g6KhHDQ; Thu, 24 Dec 2026 18:00:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ED1CC606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135248;
	b=Y53K4TdZjtgEeg3u7zGH2g9DyxsczMHMYKqn9irqBM8D+oE9OjFhPKsOoE0AcHUwfKKX
	 S6XGr56fV909p7N/OvP5HB5PbiLTXj7VaqAUZ6DHctESGHYoj3GoC5aOozw4XRdrLSlfV
	 iAW6fx+Kihlmd+xeuuencFWSqtdFrjh2ZujnriyCCJoddeHg17OPaBDd/O2To5EA9C2jD
	 Rtke4z8Bc9Zu0tssAIlcXxXsJNGuWjANVBqu3KDKUDBR1JBWYhmP/Yt6udrWFAJe9G92w
	 /lvZKZBdfd57U15IqaY3Ixv8Paunexmdw9bcoBGwWXYKP0Yu4raFV42xGScGkLsn7bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135248;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=FlnMo3yrf27GeafQdYSyWeAfUDVyjY4N6PlISvEOb6o=;
	b=Z2Zryce/LEfe++uFJIuc3f7Ia5TKrHW4NnTsUIBnhnY7uYJ/fpP8KDowckcypOMsDKmC
	 fn5QLxe34whqnXD9M0DOA0yVkYNkzOL51E6kVw92cX/z7I1u/nT1Eaw1SHNMKz8K1xIlk
	 l3pLOahqFpXGdnYPOmuju28FVcSwoKS6vnvrIvpcx3rm6G+ONdANX4SHE504VfOfRbB83
	 usoI9V8Wz6urH04Oh90ehW1XAl9ksRyA5xbL5uwiP9vh8oZwFRTng1ePbQUtpN+dyYuF2
	 cSZINXyQTsfbLGQIIQekY5PQx9cJEnBKD1uJ6P1Jw75/HMF8yA/9RxVaQZ9+XYa+NMA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135248;
	bh=FlnMo3yrf27GeafQdYSyWeAfUDVyjY4N6PlISvEOb6o=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hq7S7sYxXq0o1LFsFZDH+M/GuG0d5m02KhvPQHm7Kc1yRd5cT2j3y/N22LhEG4JJo
	 b9Zvnzfo2nOfCI5OM6aLi2qCekQHDvWvxR12Orxw+pY7efV731yC/6KyCMCLioEPD+
	 LRuiMSkN3FO6uvirm5E8UE8wefoSkLt2r+pB8cJOb7EY9O7sVQkNVJAPgI5M1LRUcR
	 MXbII8bWUwkMI3NU2MliDkqg0O9qLh61sv4sLV6PyOYJ5dn4sRYGyEk8xjLr8s+Qgu
	 8UQQeKaqR14t4ZU/4/1+grkURkospDMszoANvNX16qZHMdSl0lwrVbbT3OYJdmU5p9
	 86L81e8x3x7rw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ED1CC606EC;
	Thu, 24 Dec 2026 18:00:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5891B75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:00:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 49D6240609
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:00:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vWafxAsB5T7I for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:00:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1F7084019B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=GsACYvQl
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1F7084019B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:00:43 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn7JxReZKFTWRgn7JxBSLD; Thu, 24 Dec 2026 19:00:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135241; bh=pVRTr3M09SfFBsfzk3vojU+yJ6kzv0aioVMsSYMn2Uc=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=GsACYvQlxT7Rpmf4VGKDwH2t4ZgHmNrVApUvUGT+Xbwra6cnlgUq6qda1x/cu2J0c
 /Ko2goaYBYXWFPoSXqLBHjRVbDZY4zeVEWAezBmvcaCUYkaR2bNY5HYAH8tHwC8l1J
 GtbAt14Pvv6/NoOisfMFmffRzFMcGiDtE24NcoB+MJjdpK2lPjGaAKQNQczr2lN41w
 0C14FqNO7Q46qyLsuOGCM3fCRmpKc6WBmJKU1BvQUXxl6fE/TyPUu8vsjB/ZeQRc84
 w4szFAqv0zZnM4bkO6/1BDB3n2Al2V+vFD8oCNsrXIYP0bXPuvmGKxK+7CUjcn/Bdl
 FLDR7rMkoYMbQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 24 Dec 2026 19:00:41 +0100
Message-ID: <179813524120.2708924.7594430500839635286.br-v2-1@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHD7n3qOWnD2n/jnotRaacYr4g0G7gn8Xd203kdYzoolBlPvTJZ59Vwhfb+rffAdJBpUzMBTQ3eOYcAWc2nGW7yJhMBWe4YuqiRfMzT8Bss7Ky+MU6Ob
 Fh+rd1BrMe2Sz+aBi+YIFnVczdiOBOoxuVSHtCzpk+bzDyb/WHBbh8M6KpniM91Iq9nbTdrCO0Z7bbVFMUBBfc30WOWt5UPDjZs8vtpewRVCdUsxjTIuZKEw
 7t1BemOGtHaiwfhd9jiYTOdl43bF5qaZ9+q7jFhUt9gQh0C6AD/RTZRQV39Zgq2y
Subject: [Buildroot] [PATCH v2] package/libtorrent: make openssl mandatory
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Upstream commit 364b8f4edd5b (libtorrent 0.15.3) removed the
--disable-openssl option. Configure warns about the unknown option
and requires libcrypto even if Buildroot did not select openssl.

Select openssl, add the dependency and drop both obsolete options.

https://github.com/rakshasa/libtorrent/commit/364b8f4edd5b9d0bbc57aa28fb74c1fca86816e4

Fixes: https://autobuild.buildroot.org/results/0e27b614039a8be0c56005aa1f7e6fdbad13b35b
Fixes: 234556893672 ("package/{libtorrent, rtorrent}: bump version to 0.15.3")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- Explain that upstream removed --disable-openssl in 0.15.3.
  Keep the original dependency change.

https://patchwork.buildroot.org/project/buildroot/patch/0c8afd4287dacc70711fee66910e7a8e39c786a5.1798102464.git.giulio.benetti@benettiengineering.com/

 package/libtorrent/Config.in     | 3 ++-
 package/libtorrent/libtorrent.mk | 9 +--------
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/package/libtorrent/Config.in b/package/libtorrent/Config.in
index de6487a758..62bd9abc4e 100644
--- a/package/libtorrent/Config.in
+++ b/package/libtorrent/Config.in
@@ -3,8 +3,9 @@ config BR2_PACKAGE_LIBTORRENT
 	depends on BR2_INSTALL_LIBSTDCPP
 	depends on BR2_TOOLCHAIN_HAS_THREADS
 	depends on BR2_TOOLCHAIN_HAS_SYNC_1 && BR2_TOOLCHAIN_HAS_SYNC_4
-	select BR2_PACKAGE_ZLIB
+	select BR2_PACKAGE_OPENSSL
 	select BR2_PACKAGE_LIBOPENSSL_ENABLE_RC4 if BR2_PACKAGE_LIBOPENSSL
+	select BR2_PACKAGE_ZLIB
 	help
 	  BitTorrent library written in C++ for *nix
 
diff --git a/package/libtorrent/libtorrent.mk b/package/libtorrent/libtorrent.mk
index e4189ba957..c397f2227b 100644
--- a/package/libtorrent/libtorrent.mk
+++ b/package/libtorrent/libtorrent.mk
@@ -7,7 +7,7 @@
 # When updating the version, please also update rtorrent
 LIBTORRENT_VERSION = 0.15.3
 LIBTORRENT_SITE = https://github.com/rakshasa/rtorrent/releases/download/v$(LIBTORRENT_VERSION)
-LIBTORRENT_DEPENDENCIES = host-pkgconf zlib
+LIBTORRENT_DEPENDENCIES = host-pkgconf openssl zlib
 LIBTORRENT_CONF_OPTS = --enable-aligned \
 	--disable-instrumentation \
 	--with-zlib=$(STAGING_DIR)/usr
@@ -20,11 +20,4 @@ LIBTORRENT_CONF_ENV += LDFLAGS="$(TARGET_LDFLAGS) -lexecinfo"
 LIBTORRENT_DEPENDENCIES += libexecinfo
 endif
 
-ifeq ($(BR2_PACKAGE_OPENSSL),y)
-LIBTORRENT_CONF_OPTS += --enable-openssl
-LIBTORRENT_DEPENDENCIES += openssl
-else
-LIBTORRENT_CONF_OPTS += --disable-openssl
-endif
-
 $(eval $(autotools-package))
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
