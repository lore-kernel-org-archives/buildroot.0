Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBEF606A32F
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 14:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mEfGRVbI;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=iSPCO0Dc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ADB6382272;
	Thu, 17 Dec 2026 14:11:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3jz0kwN6hiym; Thu, 17 Dec 2026 14:11:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 330B78221B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797516675;
	b=bcA76jFUDhnKeDZZ4t2zACpTm0BANBWNUo5kBVF96VDSmfAIrssQzHxPZYKwYdFIyD1l
	 5PPpJyR6YWMEqizDZgMiLlwm03jeqN2FtHeUnEvu/LtEftzky4jPnGZj0gqSPh4uacZSh
	 /UkRu3Lox3onKgnFtE48J9SL9aqrKT4Y4Uevih7YWXRHOih2wST93BMIj5XL6AZfYWgEA
	 Qdr6eaCWqYYt7ptqIBRpLT90HNlW67UD1QwftxrgBsM0GFPeVvE9hTWQNE7HH03TD5gAF
	 QVBnJN3droLQ0vLZNomuOk996vo4NB+/Zs8b2lSCJDC1OYm+GmuaWEu3UfFJxW4UZMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516675;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=CDxyN0ys6PhNcoK1VlCJ7BCU0kj/H9nv46DLhRwoyfo=;
	b=ASECh/mxe4M6NekUER/2dR8ANFleLS6tmgt83TXtvhDHaBVNU7QVujsJP3Rpx15xKAsR
	 lK//xtDhNIz0VpmiBLetXuYJe7IEXQX/jZ3kX37daxtkjpCFV32jiWuZPDKPhdua/j6Bd
	 ttwRnlFSK8JmvZxVQlnwh1VXaZ6rMelC/jrJKbYrRSmfauQEuJjZpkAh1etU84PL6G8nm
	 +FwAmjNlfpAQSfB2kSTOhtn+X1G5Qcg2ZgORdVZ/48yZ/i2YNC6GwslcNOECyUTX1alqO
	 6gIgX7yUR2XohQ1Ic6yek81vI6iLv1FdyUM0UIJ1H780CZXU3ODEuwXJlmhvy4/O52Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797516675;
	bh=CDxyN0ys6PhNcoK1VlCJ7BCU0kj/H9nv46DLhRwoyfo=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=mEfGRVbILdAMSosP+QPj2Eee6o/2qD1I5qFsBF1zp5yX+n8Gm+wDy6cDs0i9zZtjf
	 loRHShAPXQD+ilxGhKVVuTDL4J0b9iLI8+XCJZSDxKqsp1ebMbuU3MRoB9BzZFTgfz
	 3WLZJ9fWrGsKoDYjn6Xn0RyEtLA8zY0jqpemgQk4VZ/FTz+uR5XzWQnG3GrIOJsB39
	 64qnF3Y+ZElYg/uawqu0dniP31TBZ8WbmK7IjD5aA0d8qkNJPuLluqM7PoBBHawQXY
	 50W1JecA4zQe4ipxxF0WggXeEc8DO667BdUaBOAJEpZPdt5W/cGjVta5Ad3RzTSeeO
	 geIWOwP/bwBig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 330B78221B;
	Thu, 17 Dec 2026 14:11:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B8F93F3
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 14:11:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A9FAC40E0D
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 14:11:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oCGJVkC0eSUv for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 14:11:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6252940E06
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.148
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.148;
 helo=smtpdh19-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=iSPCO0Dc
Received: from smtpdh19-1.aruba.it (smtpdh19-1.aruba.it [62.149.155.148])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6252940E06
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 14:11:09 +0000 (UTC)
Received: from localhost.localdomain ([87.6.138.161])
 by Aruba SMTP with ESMTPSA
 id eCCIxuQG91OaIeCCIxbDs5; Thu, 17 Dec 2026 15:11:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797516666; bh=Y0RDSz17QwQePtQYhxKYSJEeo0qAYH2RTS7Y3uYxl4s=;
 h=From:To:Subject:Date:MIME-Version;
 b=iSPCO0DclOaRs6nVajKZ04gvj98x3ywGRtA++SQb+Dvn72WdMyYeTKvKJ/GZtt4ju
 bgjvZGKwRzFrv/mdYDBCq6TIicUMAod6nXc6MvoCtDxK0uIRQp6Np3Sd7D965dMZQB
 b2VXhJMM5wojXDvMzYxisQq/1A1DzbSmUSJDmklY9Rw69lj1NNejjwXx3XGAagFdNN
 ckO+qOE1d9lkcg8tDzu02p2/X2jqI3y0qIv3F5A8mqq5YBZm1es8SVcwgl4FvTt5xo
 vGvEvhn/oW3qmj/24eb5e3JFg99eOSmXtsMgyKmPjyj61zC13YuJf0GlGlI1sLzGdX
 M0Kn4sut05viA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Perale <thomas.perale@mind.be>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 17 Dec 2026 15:11:05 +0100
Message-ID: <20261217141106.3464502-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHODLxjiKUhv3be8CBdxipQdwtZ12OT7qRY/hqe5PhUu78bqWuX5HDmjFpVcwW2f4S8zuNzRFCWJs06KXktAQwqFKawXlI7d6xoLqVBTc7GilyAM+a87
 P2wDLnilEZid6lEfS6LiS5e8c9zZRe41p5SQWwxfJ3RS266D+voyXbnb+YkPlt7FMP9H5fS7QxgQ6MXj5lKW1Q9Z1wgh4wtMskXlkfBb5BNs1dkuSODw2+gf
 JhUkBOdQEfwQKU26J5AdEACtbwgPYRO17SkB2lue5+Bc2gba5QfG0xnQvB91QGXIEr54Jv8TnCgYTh8LTViPsg==
Subject: [Buildroot] [PATCH] package/bind: bump to version 9.20.32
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

Release notes:
https://ftp.isc.org/isc/bind9/9.20.32/doc/arm/html/notes.html#notes-for-bind-9-20-32

The release tarball is now signed with a different ISC key, update the
comment in the hash file accordingly.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/bind/bind.hash | 6 +++---
 package/bind/bind.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/bind/bind.hash b/package/bind/bind.hash
index b2413515c1..1c9b71fe92 100644
--- a/package/bind/bind.hash
+++ b/package/bind/bind.hash
@@ -1,4 +1,4 @@
-# Verified from https://ftp.isc.org/isc/bind9/9.20.31/bind-9.20.31.tar.xz.asc
-# with key 706B6C28620E76F91D11F7DF510A642A06C52CEC
-sha256  9bfecd503ec79209d321053689c794da9f8dba993a24e9cd6bd7aa87cdf4122f  bind-9.20.31.tar.xz
+# Verified from https://ftp.isc.org/isc/bind9/9.20.32/bind-9.20.32.tar.xz.asc
+# with key D99CCEAF879747014F038D63182E23579462EFAA
+sha256  309b1acdd82cf7da0d43c2d4b6d995a41f8764dec9df7f214acdd741199bbf3c  bind-9.20.32.tar.xz
 sha256  9734825d67a3ac967b2c2f7c9a83c9e5db1c2474dbe9599157c3a4188749ebd4  COPYRIGHT
diff --git a/package/bind/bind.mk b/package/bind/bind.mk
index df1c6f02d7..78f39a397a 100644
--- a/package/bind/bind.mk
+++ b/package/bind/bind.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-BIND_VERSION = 9.20.31
+BIND_VERSION = 9.20.32
 BIND_SOURCE= bind-$(BIND_VERSION).tar.xz
 BIND_SITE = https://ftp.isc.org/isc/bind9/$(BIND_VERSION)
 BIND_INSTALL_STAGING = YES
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
