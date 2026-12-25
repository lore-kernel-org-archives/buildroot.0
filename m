Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E587C606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LIODYUfH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jFPVl+/S
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C342460858;
	Fri, 25 Dec 2026 15:36:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oNA3OtvbGc75; Fri, 25 Dec 2026 15:36:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 56D83606CE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798213012;
	b=QojxcWiweVuESjxs56uwYNvHO9BkCrQLfK4uNuHUITzeng9rdY6aRnzq5qYO5zsD9XZg
	 3Cm5la0uEk65kl6P8fpWdvfbNJXCnrhTFUvj4DnawdCdIIl13S1aZ1fKtHg1DcaOvdMn0
	 ubWai/fCC365O+Rvers34NoNd2Ys3MTTDj2Ysi+pbcgjrbrWwFJttJP1yeV8Y5oO9IOlb
	 wliI5raiH5d9V86RQzC5m9JQD9mKNWFRE4GQSMPLfvkYVtOfTr+EbhM5LqJKSunGtkmIh
	 flpBkKye1tAMmB6/ycfJMr1oQoIyj7I7sfFyrs3BHbacEZmxtv31l5juWMTYNF3ZETg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798213012;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=UTeKcbA2geoAgeRAJ80j1vSqfc51/wZE1KtmUtwcX3g=;
	b=Cknb7HXZECwzeWgq9dwFYvBfN3NVjedu6ua/ynbhk18BLNCkn4EECqRCCAInNha2dxXZ
	 h68HnrWr6l5svH7dpy0N/eSXHl+zb7dqBDNNz6JTTuyEZAqFp/zAOtnwnGKeewjvSXkbI
	 ZUIfmZ/dMPamqS0EJgynLHzCkhSmi+P4eWaZyj4hDmda3WIHp9yGMY6C1M7l03NiTWb12
	 lCeGeYQ/1XBzLm/gHzUKc+E6m26z/q3Kye4i/T5Q0kJVurCJOqgSKpw2uIKu7ShUDrQSs
	 onPlasXLsfYfNuO4zTHNlJuiEd+Lf8wAXQYPqdKkSeqp2bCr0AQLAr5lB9StMdoSWBg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798213012;
	bh=UTeKcbA2geoAgeRAJ80j1vSqfc51/wZE1KtmUtwcX3g=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LIODYUfHCpI99Rr2XMkCrQoQHvIn6RXvwKSQjxnylkHLFG1EnNeElzP/t+PueQO6M
	 w1wk8fc0ScNQtglez+ai9HwnIYC7I34IltsLNt/4a6P8ga11euVo6mZZGsItnBWjrM
	 S2k0IZ3PNAiC/VprTK5qmy/uEfgua8zRSp+Qflp3tA9P0RW3XTAh6n137mWFum1pCW
	 pRZ0/HOpia/JlNYMvNBLBvIRLeRjUrYJw4EdacP4ABL599Yt6qfJ4CTBFPVBPfh5gc
	 fL5vDpl5HAZ+4Btipelgm25GtwyR4k+tXOMUkPCseRf8ZqBxj4+BjzLGGyHJkWnpD2
	 OGECG8doXuBHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 56D83606CE;
	Fri, 25 Dec 2026 15:36:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 974E9266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7771340AD8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UEeiv0jSf3KJ for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:36:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D7A2F40ADB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=jFPVl+/S
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D7A2F40ADB
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:47 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h7LYxrM4iLOpzh7LZxr5zF; Fri, 25 Dec 2026 16:36:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798213005; bh=RTkt1PoXU2fHqLI7LGJgUlqNSqAKbKrtMVUH06JwkH0=;
 h=From:To:Subject:Date:MIME-Version;
 b=jFPVl+/SAWVa5u66rLn0m4+cz7/OoVqxcBHKZC1+5oTUEGNoCyQJy3lyC4+PFJuUa
 3cqe+OigeDP0eAZTIbs+3iqNBw5sPmzj/GztWFtiRM8qbmd2O9Jm3gVcgpYHF69mZ4
 xT8uQ4/BK6xPf3QxbFHjeB1zulVgfyCR5voU2Oj4Pv0OiyK7LYlEh5KRwzKIxh2pDW
 ihCFsUdu70RuwbqI4Wyl4KGldF1fpDbzsSbltvdNawcyAp4dqFG6P9iVP+qeIi3t7z
 /QIbz8KUQlpoiEQfoA9jadCTeJ6Uw/nlXQYfKR+F2JwCDvztvV81GDLo4n4yx3RuRj
 Ij+pSuom5kiyg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Daniel Price <daniel.price@gmail.com>,
 Titouan Christophe <titouan.christophe@mind.be>
Date: Fri, 25 Dec 2026 16:36:00 +0100
Message-ID: <20261225153608.1475408-6-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD4FXmXUIkSvTb6kj+TQrRGHOl5Fz9kyw3nZrRotFDCashP0sHfLwzQSFYqN8gGhTm5ha3E0isDrQM75CZJ5GzgqLaS+CG2G89KE4+dwydtojuw8t50a
 2cADcnt7OABXQAUemSzsIsyVA2q6eTiPk1+TKizygHfgQw0VZJsQPggu+O+Xst+1+JNT5bD85c38azNKRLitst/2O1Y2xz6DqHWe/dD7aL6BtbN1dW2nkrYD
 kK63ota3NE9OQEx91bbwndXCPWm6gA6oWTHKYNYz9liMOgt3pVUhW0i8S7u1cbHMO2iBSA0W90Yp/vpTaQ30FA==
Subject: [Buildroot] [PATCH 06/10] package/redis: skip building the test
 modules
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since Redis 8.4.0 the default target builds the test modules. Their
Makefile calls ld directly, so on MIPS64 it tries to link N64 objects
using the default N32 emulation.

Pass an empty TEST_MODULES list to both the build and install steps.
These modules are only used by the Redis test suite and are not
installed.

Fixes:
https://autobuild.buildroot.org/results/b7322e8f5841d5b38aa526cdfda5ec26848fcd22

Fixes: 44eea720c035 ("package/redis: bump to v8.4.0")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/redis/redis.mk | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/package/redis/redis.mk b/package/redis/redis.mk
index a9d4ff6d0b..53267c7e13 100644
--- a/package/redis/redis.mk
+++ b/package/redis/redis.mk
@@ -34,6 +34,10 @@ endif
 REDIS_BUILDOPTS = $(TARGET_CONFIGURE_OPTS) \
 	PREFIX=$(TARGET_DIR)/usr MALLOC=libc WARNINGS=
 
+# The test modules are not installed and their Makefile invokes ld
+# directly, bypassing the compiler's ABI selection.
+REDIS_BUILDOPTS += TEST_MODULES=
+
 ifeq ($(BR2_PACKAGE_SYSTEMD),y)
 REDIS_DEPENDENCIES += systemd
 REDIS_BUILDOPTS += USE_SYSTEMD=yes
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
