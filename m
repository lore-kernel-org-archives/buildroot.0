Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119E9606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MBwhggkK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=I8tF4FNK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C9CC40CFA;
	Thu, 24 Dec 2026 08:54:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wrzVIsnkxpRd; Thu, 24 Dec 2026 08:54:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 26C2540D61
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798102494;
	b=nhY3Q8mDGmNI3gESXesinMTQjznl4sJHOwwD1/GK3c9zQvjUxqMoqUgGSU+I9bHEJ26A
	 POYicF7UVXk93VfApXRJnUj5XvTZT9/prbnmzPxH7AzMV5UD3YHl0o76PKsr/ZlC8Y2/Z
	 5ga4Xg1pL5o3Bj259DPHPdDFqhoKoFwlgnQncJLTs5NnkNDGrWOJUN5XZckAZK6pB2XnP
	 L+d2gt1kmHY+6FUGtKejK/XZ6OhFQBVGMu0dusGZK0zCnUZbWqSz/+CV/M7ACd/JkqOew
	 aPZG0uCuAJvlOaT5q/Tlfy8R5vdlgj0N53siEX4cyURLyqWtEl1Kk8FAK06lNxaIOTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102494;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=vJA/naJPi8yLHwC953a0TpZKc9FDqxiuyuPmde6NW7I=;
	b=NHYjBZdopFi44zVAqgUjtRzTKXkkiOeWDrVI/pysVKsEabFH3FPtmysBAe5p4phmlIb7
	 7PRXm6bKChkNu/FXgfcQcY3vXg0ZQbO8Djc0B7Cp8f9T/tsJgjwKTBMZ5oM5QFa0k72BP
	 Pipg3u3WxBM74qzEB/Q6fB2D+m5J4FrDltttAweaqlITNe4J4MCZkJNekH15A+V0m536i
	 MPxecKLPtCx9GRQbdE/sy5g+MLzdhRutn1ZeqlTPBWsx+gE6ATTmaXR1e7IfotUr8Xbun
	 iA+aEwh5AGe3VoQDRRc6QBR9ic4Ed9AOyPHTQhQ9YILVkSKOIKY/BaD6EUFuB+elp+Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798102494;
	bh=vJA/naJPi8yLHwC953a0TpZKc9FDqxiuyuPmde6NW7I=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MBwhggkKK9iSuXIU1TJL6P+QovDEdSCuM98/TWYjcR8mNpcdkmvMssBAtpCmPHTYc
	 fOz6/sHPDKU+8Do3Vrk55xzC7FW5o+jsntCzVz5KBNX4TxWj9UwqS6bid5jfjE4L0V
	 3M2tFR5MtPC1+AT0pwPqd7iyjGLNWHlcVWOM1/Bis0tjhcjng38gnHBI1d7KY0sZm4
	 AROrl94GdaDEZ2adPlwGG1WQwyWRaEoidpqrbmXe6VuCZ0oIuEsiPSS34/dqnu+TN/
	 zZm06wQyx8O9qzQxglJ39Vat5rKdxcvz6ZQ2ruTC5z1ZPsE2QB9BllgwT75+9fHyQJ
	 AIVGVssgm8rqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 26C2540D61;
	Thu, 24 Dec 2026 08:54:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6F4AB1A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6C7D2810A3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NzHK7YSAE4FR for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:54:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 34EA4810AA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=I8tF4FNK
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 34EA4810AA
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:46 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id geawxK39piOfWgeayx7NAI; Thu, 24 Dec 2026 09:54:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798102484; bh=jlf7pYWWpiZx/o69aCObYf0J0pBCpyvM2Ffn/vXpSKM=;
 h=From:To:Subject:Date:MIME-Version;
 b=I8tF4FNK/d3MrncfKfw4uSnnSeKKLILmeYmDLh17cJavXg+McKY8xWv4Syk6F4Xql
 6hbAPCKaGL/nT5DAo1+lGhTa75vIGXz7diamCF5RNeNrgpzPUnj8gTcz9MOQQxpZHC
 c4NoePi/ppOFAaK6TMC+28ATAY+fcfNmfXMibe8cdRY1tv6Xx3MDR5ju2wCjgWGVun
 GEpylwlc7fcsuGWIc1D90h3Px7cH/PDQHTI6r8kiNCmffrLFT1pXnye/8yceQxGb+4
 nzj+btYj0nObNJYtlXZM5dLntp6NlqSeEILxeGs5JFj8SzjzQGCxemoIcDpakE7Uy6
 XKQsxhin1t2ag==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 09:54:40 +0100
Message-ID: <0c8afd4287dacc70711fee66910e7a8e39c786a5.1798102464.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOvXCfWMKqNDH4u/khVuDC+8JM92Mbfbd4WP/4OY7Kn6hfZkt8jhqYd4IN68A4S97ZcOofHHk4TIIQ+JmAgPih1a2DCRk3R8widc4G2zD5aSuACUTK7C
 2Hva/qxl8+qGVLFiorjXvJ0nbCnw+UWfbTkdcL5gkxZHGSeHi+iGynpfBmW2em3jCREi1nSIm01sIbuyc5HrW0pPStBp3yguLZ5OW00uGfgBmfZs7RgG3XsI
Subject: [Buildroot] [PATCH 05/10] package/libtorrent: make openssl mandatory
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since version 0.15.3 libtorrent unconditionally checks for libcrypto in
TORRENT_CHECK_OPENSSL. The --disable-openssl option no longer prevents
configure from failing when OpenSSL is missing.

Select openssl, depend on it unconditionally and drop both obsolete
configure options.

Fixes:
https://autobuild.buildroot.org/results/0e27b614039a8be0c56005aa1f7e6fdbad13b35b

Fixes: 234556893672 ("package/{libtorrent, rtorrent}: bump version to 0.15.3")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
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
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
