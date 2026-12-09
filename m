Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F81606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 21:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hlTUOIZ4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gfaaJIVC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC62560C01;
	Wed,  9 Dec 2026 21:43:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8jgE4vZku_eX; Wed,  9 Dec 2026 21:43:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 52F0C60ADA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796852592;
	b=Q5xhKg4UujLWbIlpSCDgNHTr2uZcxAbztUSXBYD/+F7vD+i9ZIQVFi/sneoFcu0aygqC
	 BUL2Z1caG6Zi1H2mtM0dAnf6SHNEzl/EiS3EEpfoCqhnYzkdy2wfJqps1U7qTGY6nlUTc
	 L77EqqdI/+3w0QY7X56zF3S9HPBIi5xMQ0nXUMIiE1NCow+LoE2saHS7UtYCl+HOwlDTF
	 v68IYisrWyJbzGzf+adiYOdquc0YMZF3pLVxK2DYrovE6zthfvxM0Fks5AfPRYKXuggiA
	 FN+DMotLT/b42QwRm4UwDZaKV0uU+f442XS1MtegLfBvM7WkaFlZr3PUyIepEmaNvWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796852592;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=9LXxN5Gs4Stb034SJxfBwkVcNjQ11uF6koNAqwMdnW4=;
	b=NXiHZXxmaFD7MgynQuOsEVY0HOliZ44YgPF6fjfpneQpY5uErwr6DX4Gql8LFdJ6HlvG
	 Bf7XbACUpYk0lStOgjfBfnIMWeTUrzaRtem8Wu9xA+erX03WD99UowlBfsg8p7dkSAv4u
	 jRe46QYrnglnw4gJ91Sg8XI9lEFVfh2neUouAbblRwmjh120sL9SpWNmnjyy/EtyoOwvY
	 OWLZuH3icmCw3pKyeQfEJppIQm9pmLKsIXUwE7zJAcisN5Ya/F4NvSwANT1Nb8G3gG5Pu
	 ugMZqL9brPrNh43tV6K+SOEymjconsfskAmus44u2sSHLP5CfqQ0eqPyvpn7YNF7eRg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gfaaJIVC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796852592;
	bh=9LXxN5Gs4Stb034SJxfBwkVcNjQ11uF6koNAqwMdnW4=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hlTUOIZ4WoSuL9vUA5p39LpV5gdNvCgxwwY9MZfgV4TvfXcHrm+idkA1cX0CeGHU8
	 fefydT0muzZkkY0w70bNhgoOsFYeha87p2O82FLtcAbS3i4aKGJNkkiKSdoRPWedyO
	 ypXAxsEov2D4vvbtBxepH1HrtByc6WRSZo/ix1quYnNNELhdgSHQD7mq2M59eHgppB
	 WZHY9z8L38nt6GUoxxJ/nDglHHVBGwfASi7FGHj3ua05JtD2r8/061E6q3uiQxA3Lj
	 sKQzwKsUZmTlc46cKdmabCl4/6xQ+W3W3VzqJmMy/yMVoXWJmx0i8U5do+TRTiFA87
	 XanSAi1IFQkqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 52F0C60ADA;
	Wed,  9 Dec 2026 21:43:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D1C0A372
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C397160B4C
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RQ3BpiBCh1Iw for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 21:43:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1218E60B00
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gfaaJIVC
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1218E60B00
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:09 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bPRNxapvz2DgZbPRNx97bF; Wed, 09 Dec 2026 22:43:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796852589; bh=85lucwwCpBMIr76nPmiFkA6iVMr3oYcoLLAo0bqqP6E=;
 h=From:To:Subject:Date:MIME-Version;
 b=gfaaJIVCg0S1tTgZjrZDTgq7/7jchFi4Z+NnlYTjvyO+uldi2/7StmUDxwyvP6nr4
 TMY91Wz2npxc2G0ucYmv7IU+J+E0hrt4MTNsuy2UDxNfRKIMN78S9Ec3W+JKM9qeis
 fdZXkXP4baZXC2a+OIzm988oVcjNkXwpT8GPyCjGE3Jcej/68wSG5kJPWfvkdsDomX
 SoG6HLIOXTpOzHIIabeUl5B1y3aDkIRaLLFZ2mKFvX4ulhK83C62PRxLXd+Z2b5Or+
 6iYldHbI19MqtJhNKWo4Rk3lDCyNsgCdIdHtHNOWTF5Xd6ENnr6GNSIgvmF+Ovztr7
 /Mctyq6tNVQzQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 =?UTF-8?q?No=C3=A9=20Rubinstein?= <noe.rubinstein@gmail.com>
Date: Wed,  9 Dec 2026 22:43:08 +0100
Message-ID: <20261209214309.3307071-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCDLeoshMTXe1LtV/lHZzZ08f9M3v45o1k23D7qVTlc3p1UtgefZd+NNrWpQnrYqM1QR6KxKjDnatxx2/5PUMBcWuptGLDiUa1SQWwCbFUsr7OJMZ+x1
 NOyJJN6/bEPCMrUyIQD2wwkBAgsuVzAewidurUWkLI9m4m/+qEs4os9UQHCaSH98TpCb1AS+4o/SwYfjvLLmyL3C+xO9ezfqj++7QyyH/OnLIQOkHfGVmmIo
 YORmchEoQPmBDIfIcgZEPhngwlUr6ahcdRn4x5+9eTwfonwB1MwRD6e2hx2UHZm3rNPFTwjsahK+v4GO4Ab9Ag==
Subject: [Buildroot] [PATCH] package/trousers: link with libiconv when needed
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libtrousers uses iconv(), but the configure script does not check
for it. When iconv is provided by the libiconv package, libtspi.so is
not linked with it, so linking programs using it fails, e.g. botan:

ld: .../usr/lib/libtspi.so: undefined reference to `libiconv'
ld: .../usr/lib/libtspi.so: undefined reference to `libiconv_close'
ld: .../usr/lib/libtspi.so: undefined reference to `libiconv_open'

Pass LIBS="-liconv" when libiconv is enabled.

0.3.15 is the latest release.

Fixes:
https://autobuild.buildroot.org/results/034/034a082ecffbc41043e65c134b260f68f939b0c5

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/trousers/trousers.mk | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/package/trousers/trousers.mk b/package/trousers/trousers.mk
index b84425dea4..2df359cfd8 100644
--- a/package/trousers/trousers.mk
+++ b/package/trousers/trousers.mk
@@ -14,8 +14,11 @@ TROUSERS_INSTALL_STAGING = YES
 TROUSERS_AUTORECONF = YES
 TROUSERS_DEPENDENCIES = host-pkgconf openssl
 
+# libtrousers uses iconv(), but the configure script does not check
+# for it, so link explicitly with libiconv when it is needed.
 ifeq ($(BR2_PACKAGE_LIBICONV),y)
 TROUSERS_DEPENDENCIES += libiconv
+TROUSERS_CONF_ENV += LIBS="-liconv"
 endif
 
 ifeq ($(BR2_arc770d)$(BR2_arc750d),y)
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
