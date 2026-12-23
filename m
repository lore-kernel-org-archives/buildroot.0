Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DC8606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k3WDTyiX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aBljqp/l
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 022DE40BE0;
	Wed, 23 Dec 2026 21:51:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TFFiT--jQ9UV; Wed, 23 Dec 2026 21:51:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2602340BAA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062703;
	b=VTJWFn+d83I4v1CKKarge9hvwK/CHc1CHaj66n0a6VjA9IG1J/xwCsKRK1i8fgxuLWAH
	 KIaAXjx8thB1on8smtdl0Meb32XcZQtNf5vstBVbx1xpFatpNrF52WouZeQ5NoejEzbWy
	 dH0WDXXlJsfKwE7f+9MqSsIRwsqNoc9kBeyes9v/NHwMXuXPo7vSxMTez2uzlcleNCnj3
	 O5eSJ8fgY/Hc32xyeRAeTstMGP08qPjqtCQr4hfqZmFyqcnou59TL8dqJHBC7uvjI0w2G
	 ViSwwey/TcOLxOSvkNTGe6WM+J7KLj5jbsur/hj//U3g3TPmCLGphQVlUCI+Jj7ce8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062703;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=TrH8z5FOiE1J/bwiAQ027sRhSYzqljkZF63OKPf/p2A=;
	b=krkn+coNvKPlEFWxI3Atz4pjI2/NdntDALN8WhmfG+SzXmBf5UyMW/3w/7Ckos7/P6uG
	 wQP961JiGPYk9O6/acQHxvmttd/es7V7w2AQEvav4AQGVeQCB8W+b7ewbfp3ehC4JqwWr
	 oQaKX9sZ38EwUOSJZGM/Xp3vO+DUyUkDYvlMKA5s1GAi3WctYmWCBInFsihUloElsk1rX
	 HgxtisW8Fbjq+CJ47eqz/kpI82PEmbcJEMygLXNPFujeearBb9RnCKa3f92Zvg+PLvnps
	 xQqE0Zt6Axr0xS6CZN+oINvUtrf8ZSNPFPYlcapPM0p2hP1d7agwChlQlzbtAemhayw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062703;
	bh=TrH8z5FOiE1J/bwiAQ027sRhSYzqljkZF63OKPf/p2A=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k3WDTyiXlqhwfDGuLRDlbbgrgbNs+NvQ92waIL/ExYutqTzPoEtuW4tpcdKlKZCft
	 yi5kPietx0zmemY27KcGtJvfVrZC/iP+jnMvIkgB1LfYZISV/vWSICU4vv7EeZYxdc
	 ch/cSy2OGP4i6S4ZZIc3HLzvCImX1qO4RupRABAzln/f3ShVcEkXH+UyDsdoMY7jq5
	 3CYWeMFKZEirHzC7/2x/A2YFN8lCI2NktkKxykOxLEq78pw1fwuOFg/sptEziK5cce
	 xZFLacKZqqNMaYa/GHBVvDxYQDqirS+8N5pHp0s3fo05P2kt3shb8iYWcx6Ft0dQ5A
	 XK6xeNYrI3ctQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2602340BAA;
	Wed, 23 Dec 2026 21:51:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 184472F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0A698400E5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZBjLQleUB-R9 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:51:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E602B4008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=aBljqp/l
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E602B4008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:37 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUFDxpesRkTaPgUFFxQkcD; Wed, 23 Dec 2026 22:51:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062697; bh=Jhm6rCydX6MWp0FtFTBrdL8FYwUxY227Oe0CEStyOxY=;
 h=From:To:Subject:Date:MIME-Version;
 b=aBljqp/llV1LJXbj1IHh6AzmH77Ts0488dF9UWf8ZXIH7qvWcy4Wakl1NvV2xjd1a
 LEzC48gmt2gnxoJ9QKqhllr5ESogeNZeaaHZBzdpwLCG+6L2Gw9wFwgXyHQ4Bz5o0W
 2gtJPAvW33A0iYMicNvw3wxvxbE6l8ksGBhlH9cxFxyY69tfyu5HijcQUdBT0g6UHV
 Ib0xO5nzEapykaKwGEIwVRDbCWhczZx7egTnWoMnXFigQQ27y6hRumG2+WbmivSqGo
 V+PYYkuUf37WqYHiBeSvRdse+uHulpyZ927WaJnN7LtEAwcBbaeVq7Io10PeWh/xIY
 6096OYEjbgryA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Wed, 23 Dec 2026 22:51:28 +0100
Message-ID: <bdf48729d4163aedc9139a243222414527c3bb78.1798062664.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKcRegNAKTmWyKgK2MQFAS/P7gai6Db4q48HA7JZjgjwzogZ28qRfQzOL0vLNbSN9IJqnnLyWtjW3PnNhXa+bRQguL+7k92FidkajQgkcXKY/4a3kxkF
 lce+7XGAqeJJ/qbR6CS4EIbduzEabtcOijcuJ+dU0GrLpPy8YkLVATl5nnjBhnDFTE1zvo+iFVI237yFf9CynfL9HSZ4jHtYrip/lTFbdDh7qRE8WiXA+nso
 3jKODlFFv8fS4yLqvXpjsR73H1RJXOqj/+XWHPCw/pA=
Subject: [Buildroot] [PATCH 04/10] package/qpid-proton: fix 32-bit
 cross-build with CMake 4.4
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

Since version 0.35.0, Proton uses FindPython instead of
FindPythonInterp. Set Python_EXECUTABLE with the case expected by
the new module. Otherwise CMake can reject the 64-bit host Python
interpreter when building for a 32-bit target.

Fixes:
https://autobuild.buildroot.org/results/610aed0de910a7a8b5be996609ed575b955b24a9

Fixes: f2a3cd9ac4db ("package/qpid-proton: bump to version 0.35.0")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/qpid-proton/qpid-proton.mk | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/qpid-proton/qpid-proton.mk b/package/qpid-proton/qpid-proton.mk
index c0b6be459b..886484db71 100644
--- a/package/qpid-proton/qpid-proton.mk
+++ b/package/qpid-proton/qpid-proton.mk
@@ -30,7 +30,7 @@ QPID_PROTON_CONF_OPTS = \
 	-DENABLE_FUZZ_TESTING=OFF \
 	-DENABLE_VALGRIND=OFF \
 	-DENABLE_WARNING_ERROR=OFF \
-	-DPYTHON_EXECUTABLE=$(HOST_DIR)/bin/python3
+	-DPython_EXECUTABLE=$(HOST_DIR)/bin/python3
 
 ifeq ($(BR2_PACKAGE_JSONCPP),y)
 QPID_PROTON_DEPENDENCIES += jsoncpp
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
