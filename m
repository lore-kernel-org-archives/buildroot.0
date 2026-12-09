Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A58E606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 21:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IO1QvaFZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GmjZwYA6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 119B760D5B;
	Wed,  9 Dec 2026 21:43:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V2953nHWSplH; Wed,  9 Dec 2026 21:43:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4ADE260AF3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796852585;
	b=FSwoYi4Ns/ZbhMJ1e4qGbfTqAJs7hyBsoJ1Kdclbdqy0tOUUW3odil5hC2zu7iDHLwSA
	 I37yLmNniyPdJDNpTu7zMaBuRwTHQHPjZiiWTdrRQCa7Q0X0d1oH3PUSfsBNlgehMn4gB
	 m1Hb6bAAUzZLlawDdtDu688qRrZw2imNHTUMxrMB1DlcYkyihW566KBk7OqNVR6o5heVZ
	 S72qh7vnKIzsVDelsPYqpYYupkzVD9/JuR5b3YCyBNFk2YLUUGL4dlXZZpjAh0O1p2Qid
	 d5fCBpOqdfFhWao2Xk9kQ2Qx7tOljccKtm2wYc2zYPCmO23v3/yTVmpD+F4Z50TLUaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796852585;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=u62xxy7jKOBdly7sxoFEnOQbfOm2/W+SecHFCQgpf+0=;
	b=sOH9ToVFHoVP/nwoDGiVH6qGEND6BWrIgFGN19mw4crRvvf/JHENGwxxRK7WUfcWHGsV
	 xig5fk1DZaLbm41nS954l0fJBsjEibLYP9YH52e+qrigQ3Yc51hImBZHpGZLa9i2xVTNp
	 olIrcqvZ9HM33gAhHSekpwTEhEHHLEx09ExdaMc/+XPkE3F6pRYLzKQPjXQOBXVlJuW+a
	 00OGoTQ+7+sgaFvzmEDA73U2TAnCAIv4nSoB2hZw6GBxV778E3xG2UQChqOQXOMvNQmbR
	 U/6/XER4INBoOh1N2Xc51n0aAbhZ1jEYdGBv1DPJCt90qQRnjh5/U+fMxlcVRmOcR/Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GmjZwYA6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796852585;
	bh=u62xxy7jKOBdly7sxoFEnOQbfOm2/W+SecHFCQgpf+0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=IO1QvaFZqFnYc1crRZc6+i3ZBBlAEtbIC2eGPCCrqX7EvfiyBAylfcAkSghLpHz25
	 mURAjihQ68gnlrd9uLBMiyDSYSzKDqdojRNwlUC6tXmWC1TO4m/ckFAS76Iejnvu97
	 gbZugOtC7HD5HiOc96BBZzkA2JNhYYnJuyT/6FkS+WxLDo5QapuQ+mWKHrJkgNhkBZ
	 fLT3P2pY+ZBdpXT0iyjv2m0ecPyp+l4hnR2QlIeczDuT9RnbtI96fVXWbpvXcbp71R
	 jEE1srl+McNvmpas0ZZVQJaIlfexXTzT96ZVTp5DLv7Mg9Wjh96WpbVeWZF3OYfS6F
	 THpGl19RApkwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4ADE260AF3;
	Wed,  9 Dec 2026 21:43:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C17C372
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6E9FA60BFB
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WjXVTseQhFdu for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 21:43:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3D9B860B00
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.132;
 helo=smtpcmd04132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=GmjZwYA6
Received: from smtpcmd04132.aruba.it (smtpcmd04132.aruba.it [62.149.158.132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3D9B860B00
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:02 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bPRExLhECtleFbPREx17U9; Wed, 09 Dec 2026 22:43:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796852580; bh=ZZBLhBBQULROm8RSSXdaGdmdFsYN00totf3ZkefWwro=;
 h=From:To:Subject:Date:MIME-Version;
 b=GmjZwYA6DXtGGRE5tdDLYLFV+Iohpe36enqkqlIRzGq0oX8VPd8LYrMbt5rvgVfkU
 kGbh0riL4LurmsVm3CaxqJs6TQoPF3b6IbjCYcOHChMde3orkoGaueffCLY3vsg6zJ
 LQ0IIbUmJw9zklhnzS8pi+Z9QFVq78SYsB16YHrIsaWGQpnFP5byc7ejNj154mOyAy
 u5TJwJC9OPCKjyBNfCD4TdiHzBXItWbbHh8WQHR4dYPaAnm4+R3Xtl5ahcJixUuzuJ
 KXnFubQdcfjWfonJT9Kt282fGMIps9vQ+txPsfz88+nMH5a1Qp5dHURGt63LCW7KjY
 nZr0H6TJfcP2w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Wed,  9 Dec 2026 22:42:59 +0100
Message-ID: <20261209214300.3306579-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMRb/42I6rLoTH6manFdDSg8DVWTNP7mx8xzY/ioEg8CDlea1WfuQB2gE9B05n0i/4qZGt5KWZahcEMuDwTOaE3gY2eu7b6qk4YC21h+oB830qCf3ypp
 rf01Kbzv6bG/j7kSj248jCf0mOcnH+Zy+W3W/SsfotqS0KbiTrig4B7f3Yc3wkBIRAgk8q+X1qAopvxQZ6yKVIhFoUXrp8h6t+5ZRS4mYbpBZC9NZqTTw40d
 aiZGpuW2yJ493IMpxn7hnh/2/YUh+/muVmNi884FGXvb9AGzDcDTIjwJNl1vpBjcW9d4hOExoiw5kDDfVZXY5NWrhph+RCR1aV/Zlzrg6dA=
Subject: [Buildroot] [PATCH] package/libdill: fix shared library build on
 i386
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

On i386, dill_setjmp() loads the absolute address of a label, which
needs a text relocation in position independent code, so linking the
shared library fails with:

ld: .libs/libdill_la-cr.o: warning: relocation in read-only section `.text'
ld: read-only segment has dynamic relocations

Add a patch computing the address relative to the program counter.

There is no newer upstream commit.

Fixes:
https://autobuild.buildroot.org/results/a0c/a0c288acaf5d19c52e3cbb340cda67769a4c25f3

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...he-i386-dill_setjmp-position-indepen.patch | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 package/libdill/0001-libdill.h-make-the-i386-dill_setjmp-position-indepen.patch

diff --git a/package/libdill/0001-libdill.h-make-the-i386-dill_setjmp-position-indepen.patch b/package/libdill/0001-libdill.h-make-the-i386-dill_setjmp-position-indepen.patch
new file mode 100644
index 0000000000..4211dbc43f
--- /dev/null
+++ b/package/libdill/0001-libdill.h-make-the-i386-dill_setjmp-position-indepen.patch
@@ -0,0 +1,47 @@
+From 64ccb9faf69b76aec91956756e58318d22b520f6 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 9 Dec 2026 21:33:18 +0100
+Subject: [PATCH] libdill.h: make the i386 dill_setjmp() position independent
+
+On i386, dill_setjmp() loads the absolute address of the resume label
+with "movl $LJMPRET, %ecx", which needs a text relocation when the code
+is position independent. Linking libdill as a shared library then
+fails with toolchains that do not allow text relocations:
+
+ld: .libs/libdill_la-cr.o: warning: relocation in read-only section `.text'
+ld: read-only segment has dynamic relocations
+
+Compute the address relative to the program counter instead, and tell
+the compiler that ecx and the flags are clobbered.
+
+Upstream: https://github.com/sustrik/libdill/pull/246
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ libdill.h | 7 +++++--
+ 1 file changed, 5 insertions(+), 2 deletions(-)
+
+diff --git a/libdill.h b/libdill.h
+index 7063aa0..1a8448d 100644
+--- a/libdill.h
++++ b/libdill.h
+@@ -189,7 +189,10 @@ DILL_EXPORT __attribute__((noinline)) void dill_epilogue(void);
+ #elif defined(__i386__) && !defined DILL_ARCH_FALLBACK
+ #define dill_setjmp(ctx) __extension__ ({\
+     int ret;\
+-    asm("movl   $LJMPRET%=, %%ecx\n\t"\
++    asm("call   LJMPPC%=\n\t"\
++        "LJMPPC%=:\n\t"\
++        "popl   %%ecx\n\t"\
++        "addl   $(LJMPRET%=-LJMPPC%=), %%ecx\n\t"\
+         "movl   %%ebx, (%%edx)\n\t"\
+         "movl   %%esi, 4(%%edx)\n\t"\
+         "movl   %%edi, 8(%%edx)\n\t"\
+@@ -198,7 +201,7 @@ DILL_EXPORT __attribute__((noinline)) void dill_epilogue(void);
+         "movl   %%ecx, 20(%%edx)\n\t"\
+         "xorl   %%eax, %%eax\n\t"\
+         "LJMPRET%=:\n\t"\
+-        : "=a" (ret) : "d" (ctx) : "memory");\
++        : "=a" (ret) : "d" (ctx) : "memory", "ecx", "cc");\
+     ret;\
+ })
+ #define dill_longjmp(ctx) \
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
