Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36FC606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bswSw0td;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hS77f6Wv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AFC7960B75;
	Thu, 24 Dec 2026 08:55:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VA4HYtrv7Ve6; Thu, 24 Dec 2026 08:55:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C54FD60BAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798102508;
	b=lC70jP/r1LNekzl28I6Ot4eQt1C4wMYciS84G5INow3S0N7CKypzExO636K3xr5mhq6d
	 wnTDZw3zkbFclt4YgPB/dUkeWxz2SExA2FLKre+eWCc30siKeEdKuZzrnmvpOVuafbChl
	 h3T1tX1qS46v2+9Y2AihsXrECk9eyNnS+tuE459xSzneYgJAVCg12PiN8HSHBLM0oJTGd
	 I0uk+xjOkW0TseHuPAorj0JHtqdn5luabW9orlHnbAxSugMn8IKBZF8/wHRW7Z55qX7Gz
	 Bc8wC4Ovb49ZOMU5Pf9Mc+vY8wPoBirSpADvaaxCysk3fX53F+pVsUyTteWgJPbzW0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102508;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=bAhC9VUPYFsswQaitiOU/LNrl6HFEfcC+uu9xcC/g/8=;
	b=NLl9QXqHWdUsouiAq1FBJMZ0QnTrA7JF0W4vWgFU+jvjbt9zBcQ2buVRTHPvw+vTrgq7
	 REGrpxD0xrFAmkEHRvjkEqQaUoLT7M2H2h7WQL9XgCSdIQB9671ChNEKczaux01tmv1Hm
	 0GBnBWVfoJNEHefM7junR9pe6HHvGbacV/0I2Oe9xnUuaNWRbNZbhPQYfdgiia2JqTkB2
	 wz1k6GEx9z6ZTP1ktCxKGlPUIYUbFEwQjBMHNEo+eTC7Ap529UZ8v0p1BO/byFL8l6nL6
	 r3a5riNBaw3bwIkRRVIEM7aT8/8vRgKRl+L7WEyPmaEAI3EUhP34vm6ZsGXyhLmBZlQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hS77f6Wv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798102508;
	bh=bAhC9VUPYFsswQaitiOU/LNrl6HFEfcC+uu9xcC/g/8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bswSw0td4ouS+Ov5xbatio5a90gy6H/aLDFl3nokNJst2jRoNSf9JyoFi9oC2ctip
	 OnmLx/VzM9yyG+fRP37gWPl5lCDcLpcj+cdztD7fPs/k0/1sGbgTuz+TWQszmlmLeX
	 jAaj8mHyn+IEAJ2cInJWqHZlaJND1joGIis0q+EFK/XkC4yCH6kO9VYHn+h58cuy2I
	 8UMNJhDtIkTGZNSDF7SmgKd3u2CdZMMizbP5u+BsuJW/CjjEOCR1ve6oz5wN3yzhl3
	 wI/d5vMbAHzit5mLu1Z0Wu79Y1uzutEOL+TCdhswh0DeEcH2Gv/8DvJ9xnzKZjEgsV
	 AG36HEYxgGqPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C54FD60BAA;
	Thu, 24 Dec 2026 08:55:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A9671A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:55:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1F1DE60B59
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:55:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IwjEQeFP9tpB for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:55:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EA46C60B57
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=hS77f6Wv
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EA46C60B57
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:55:00 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gebBxFvaz6VShgebCxmkAO; Thu, 24 Dec 2026 09:54:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798102498; bh=RpTkGY263EMd+HmqChVRH7yJTHHomuHW2WJJtwqvJYU=;
 h=From:To:Subject:Date:MIME-Version;
 b=hS77f6Wv5b4x1/2PDYR14efW3xoPwkEmPot4YHO2KpMV8cnPY/HQ531oPObcO/8Ld
 FUAURd3jAS/f/Mc67YJZFy3Sl6WFALTkbUeple+6WngDFJC18UsEgX5BSZFQHadDGE
 1nR8XgKrBMw646VkieblAtD82O+ipkN216GcuBMLAkAJ7yRwt6N/1xJD0oRgHaGqzh
 kkWeiZQJ6aQaljuqKe9nMvJ7fXFMu0uL18sIKM863ccUBwfwRFF390v6GeZF2I6m8U
 6SUMKTUzpwGWf8z/wCR+ZcmwDpG2vTV9wt3UW1ZypS8MC6VNp/d0uesKTuYlDUXCza
 vAUhyu/G2VZ5A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Stefan Hager <stefan.hager@ginzinger.com>
Date: Thu, 24 Dec 2026 09:54:52 +0100
Message-ID: <74d1aee21f95fcfe3e1171bb72c8fab1e05dc0da.1798102464.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCarxMqrbftAYRcZ0VzUQxuXFNLRUcy+fkj76381q4s6IxcOJdPpgC4jmxthr5pX65nN5YyJ9+acvr1I8dqGh6iyGUIQp+fWFceXIDpL8g97igKTgZDU
 Bw4ClRoZnbZS9HDxoEpcwl1QwA5ozCjJ48RCvpB38cf5aHOZaytGeFXDO0stRSgGLfFxoFTXb0DxSd12764Bl3Kzjn1DFfLPYvCngIcLZjxkcY7tmvHhNw8y
 wDBS8LH9iovnntpUFO0D5aZkIoHbBaqw/+3BIAaq+V8=
Subject: [Buildroot] [PATCH 08/10] package/gemmlowp: needs threads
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

The CMake build calls find_package(Threads REQUIRED), so configuration
fails on toolchains without thread support.

The only reverse dependency, tensorflow-lite, already requires threads.

Fixes:
https://autobuild.buildroot.org/results/f31814f2528857f19faefb94838ff6899f77b809

Fixes: 1cb85a5cb1f0 ("package/gemmlowp: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/gemmlowp/Config.in | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/package/gemmlowp/Config.in b/package/gemmlowp/Config.in
index 379450d1b0..0d8a41ade3 100644
--- a/package/gemmlowp/Config.in
+++ b/package/gemmlowp/Config.in
@@ -1,12 +1,13 @@
 config BR2_PACKAGE_GEMMLOWP
 	bool "gemmlowp"
 	depends on BR2_INSTALL_LIBSTDCPP
+	depends on BR2_TOOLCHAIN_HAS_THREADS
 	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_8 # C++11
 	help
 	  Low-precision matrix multiplication.
 
 	  https://github.com/google/gemmlowp
 
-comment "gemmlowp needs a toolchain w/ C++11"
-	depends on !BR2_INSTALL_LIBSTDCPP || \
+comment "gemmlowp needs a toolchain w/ threads, C++11"
+	depends on !BR2_INSTALL_LIBSTDCPP || !BR2_TOOLCHAIN_HAS_THREADS || \
 		!BR2_TOOLCHAIN_GCC_AT_LEAST_4_8
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
