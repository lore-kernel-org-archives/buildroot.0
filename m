Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3AF606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aOKaGIa1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Jih9mQOC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3835460AA8;
	Thu, 24 Dec 2026 18:02:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hiOolRQB6Hsc; Thu, 24 Dec 2026 18:01:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 35E6560A7C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135319;
	b=RXH54SdxV3ORZ4kUEdChEt7PaII8BJ6bR3tyluiDXb3GwW1DD3P0qVdls688nd5qpPVF
	 rc+qrqRH5RtJ/sRlvhK8hXlNf+2UuwjHmkRjAnQx4Dv7Vcb8UZwHjPhsAgCgJNGXo2omz
	 5VO6JV9Xc1CM5p+LdJyjN4hagVPq6VrrK7T9klNdPHXqF3pCNYp0lCKgTkVy+eW77/sY/
	 zD3SIkIiw2ttNLEnyD54oftBqw+Sj1eMkPoOlhqWWZ26qAnyAayf3EMpkImBqDJ1mbcPU
	 V3O1u0zZQqgfCh1AXUPRqmTb9jdu1MWNp515EZHBfXkLbp2qneHMf4slUvC6mW96J1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135319;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=VZOdEcL49rvtZFu8bEH1NRkNrn7PQxr8Cfik7nvB3aY=;
	b=iDtW+nv05U6LUYes0WJnA0/cpUMOM6uqKILry8gtrvTo/w7aQNjQn6oXj0XyNtRKFsD+
	 pkQl4yc+QucBGPjdshUvxOmQRdN30tXJ1Xnp+lS81TdjLbBIwVuTyg1HQ/qZjNCu7FyC+
	 XlvSMl1mkT2nC9090uI4XdRngXBZ/1ZXT8Luxy/reRKlEgtf/dQWv3HjNE/KpTDTFSQaa
	 ztACaIVr5jApz4m10r0RYP2cOyGus7SSpraCnMFU1C9n/iB6USk8XGeJ8uj0IgZeI/B0F
	 uu7tcgvavTrDeKuXgZ0D7ENIcifvsDbOPVdnYGYdpwV5IJLsAKdgBS1/T1iyjEiPCLg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Jih9mQOC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135319;
	bh=VZOdEcL49rvtZFu8bEH1NRkNrn7PQxr8Cfik7nvB3aY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aOKaGIa10RtY3/sN0eS/R1AdhRBeTrwvE5o3Q+wvrUbXRRxt0QW0OOYC64ai8fHIo
	 BRUartKLb6dG1ZSGFhdlwyMAolWGRz12HAw4PCR/96JBZ2txv4inL5rdAYjYFlP0jz
	 RqnoDnGbQCq5iZqqUB8CR85r1zbjs4QY57syay8QNyP0Rwm/Y1GAgzmljRARs+4zwh
	 Y+anrAXyKLCi5Ykxc5EYNt7ui/FLkSIv/J/blnFgu8c80lpuIY7HrYta8HcApGkgMp
	 QIbCUTU+3bfEfr10SmPALP8PfGHio5Z9Gnm/oAUSJJEvfo/mw/NldbVQ5Pz2RIuQ/j
	 SwD0qzRFIKsVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 35E6560A7C;
	Thu, 24 Dec 2026 18:01:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0CF912F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E71BF60A56
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jGRA9F9T3SIq for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7FE4A60AA2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Jih9mQOC
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7FE4A60AA2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:53 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn8SxRf5bFTWRgn8TxBSXk; Thu, 24 Dec 2026 19:01:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135313; bh=e8Tli+dB1kXnfwitVlpq/c+/Ow+WZjEGfGj+h6aNVa8=;
 h=From:To:Subject:Date:MIME-Version;
 b=Jih9mQOCm15+phKw78OKWB8X/hgHYggOoHXJPZasxgV9i5i0S/ec4kIemDjrsgItc
 WWmpDOMZq8S2T/LM9w7aW3CpQO1kgwXRkFd2YtH3IPqP2R4K8zwRLsaMDG8Hd2euA+
 YJ04gnslDHxaR3ssNTmXErF3DVijSCY6EIzp01ssdLqdNlASPmOARcAh8z4Dav/io/
 T7CuVMfL1fGhIf2vl8HXISguYUqs8BGAtALQW/fO6Kes1j8fZF/XGfUyobmHLqmHT5
 pB9V45kCh5Nz1wYllhgxuFjEyoVGLRyfpb4wtdPo5vlkRy/rILnl4OytpoJoHSaUIC
 +GudHPl4t//qw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 19:00:58 +0100
Message-ID: <8eca333cdc876494d5114d70f5013e4577b6464c.1798135259.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
References: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBk4N4jrqZj1lbEcJpNL0R9B0Mr767VyGKIFRn5Cl+6e59LgdUB13sBPBDi9sZiIqYAEqGFjKZopE0pkBXG31+/yjVtRlm2EeAb5KWyrxhYQWt73brzL
 IASrMt4/ZfQ/EChRAwheOZV150+qDGFuYL/yRTA6ctnYx2FOj3jffFJ02Rb8EMLOh+R2Nqhw5JzMd/ckbCxnbwj2f/cTcdUhObhsZRttBiwCPXX85uCAZFeY
 k52/Ddpb037jkfVof1Y4YQ==
Subject: [Buildroot] [PATCH 10/11] package/dahdi-linux: fix build with Linux
 7.4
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

Linux commit d6bfb4a05aff removed the inclusion of linux/umh.h from
linux/kmod.h. Backport the proposed upstream fix to include the header
declaring call_usermodehelper() directly in the XPP driver.

Fixes:
https://autobuild.buildroot.org/results/3c4963669304734922ee4cf859e6c46f396f3ab5

Fixes: b13b064aaa1d ("linux: bump latest version to 7.4")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../0010-xpp-Explicitly-include-umh.h.patch   | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 package/dahdi-linux/0010-xpp-Explicitly-include-umh.h.patch

diff --git a/package/dahdi-linux/0010-xpp-Explicitly-include-umh.h.patch b/package/dahdi-linux/0010-xpp-Explicitly-include-umh.h.patch
new file mode 100644
index 0000000000..f557622458
--- /dev/null
+++ b/package/dahdi-linux/0010-xpp-Explicitly-include-umh.h.patch
@@ -0,0 +1,32 @@
+From cc46223c834a9567cff69cefb7bc19bb0d02c530 Mon Sep 17 00:00:00 2001
+From: InterLinked1 <24227567+InterLinked1@users.noreply.github.com>
+Date: Sun, 27 Sep 2026 16:47:46 -0400
+Subject: [PATCH] xpp: Explicitly include umh.h
+
+Kernel commit d6bfb4a05affc8083a45feefe0bbf715968e0d9e
+removed many includes from kmod.h, including umh.h,
+which was originally split off in c1f3fa2a4fde2818623b42e3f749bd478be5dec7.
+
+Explicitly include the header ourselves to ensure we
+can build on newer kernels.
+
+Resolves: #113
+
+Upstream: https://github.com/asterisk/dahdi-linux/pull/114
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ drivers/dahdi/xpp/card_global.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/drivers/dahdi/xpp/card_global.c b/drivers/dahdi/xpp/card_global.c
+index 064edbb3..852d8973 100644
+--- a/drivers/dahdi/xpp/card_global.c
++++ b/drivers/dahdi/xpp/card_global.c
+@@ -23,6 +23,7 @@
+ #include <linux/module.h>
+ #include <linux/delay.h>
+ #include <linux/kmod.h>
++#include <linux/umh.h>
+ #include "xdefs.h"
+ #include "xpd.h"
+ #include "xpp_dahdi.h"
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
