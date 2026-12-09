Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700D4606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=I3qiuUf1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Q68J2SMh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39B986FADF;
	Wed,  9 Dec 2026 18:47:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WCAJ0bs83Lio; Wed,  9 Dec 2026 18:47:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 848C060E5C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796842055;
	b=JIZjPcAcL4cwl8tT+L9jCQO3ajUP8uSVcm5b8Wz7NFYG04Ay8olTzACog2Ne1kavdg+x
	 5bR86ujV3KI5t4HLOfiiBFAGaPWVwuXiiahVdb6r7ZOD3IFR4+GBX19pSiItQsMwPZLNy
	 RkJ6eRz8lV3mXw5cvAONkR9YdtDmJY6oMjYaMUhLZ+HSvnEzTYxg0hJ66oOesymVOHXp6
	 ea5qSSdoTo7kd+6XgfCoVsHcGQ52uJ718BU6YNIwoCMT9w+lr3LzYYbBFoRCgpsBgX1YU
	 gog+rkxytahRVqFlBa2NOPrq/Z3+KNtC9EzNYiI96BVxpwUobmI2LO2/VfHlKKMdWbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842055;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=UeRg6d19NgouEiM7UHO8X9ktVr4+aDmOthy1TveJ5aY=;
	b=BXaVytjBO2Aiz2zYuO8qLphPCnpRjK/G1Z02BjWg167PgHY3lyAuZF38p8fckXR/iWWj
	 aXa0qQRd7Ca7KITdxtH5YS/7yUXY+sVz9c9x/02Y8/nGzvZF2xl/sIoJ8XkhcdSdhNn0s
	 N3yKa2ICGDd9FXPL9ONVLPKVz/XkkQ+1OishH9BFMFMfeWA8X8zpwckglcHk/F5E+EDat
	 YnUlT2Ernw18qsEd+MKwAzPaiSPdizOk6vUv0w3GB+qWqitTTLNzgxtCbiFh81raO/2Qy
	 ZXvea2dqqtlvYHkuH62JrkNFWgeJku1yp9Uw7hKGXEGSDwPsRBWenxB/oY/THHOuhow==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796842055;
	bh=UeRg6d19NgouEiM7UHO8X9ktVr4+aDmOthy1TveJ5aY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I3qiuUf1IKPAEl/nMmo4SJHiQVL6n/X+fFXXfFa+xEWuDpL5EZSegGw/RRLEykIYA
	 RSscFcnZS/u2DY5Tjel/SH2iV7R9sFwU2VyA1zVkaQ6U/GAiH22qwLN9pmc2behCEp
	 eIFnaxCRb+MLVJFXarpUlpGSCZVL+ty8GfzxZm/bOBL6LGZqjLC+jIQ4pg0BoXFDE8
	 mrUYhDjT+66W3FQmZChpA9F1L8GgpgomltQF6NXqR9LnuP+KkFZJ7dK4jwMU/s1Zmy
	 qNZ2WgPt1euzU0aepG3WsrONAxX3eZUmtsddZsbNL5EGF3hFiOlMrqNwSStAjHf5+K
	 c8hIcWtcCfwXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 848C060E5C;
	Wed,  9 Dec 2026 18:47:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id ACCBC47A
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 92A1740167
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vwp6TlwdeVC8 for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:47:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 146F640638
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Q68J2SMh
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 146F640638
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:26 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bMhHxZK5G2DgZbMhIx8Xgq; Wed, 09 Dec 2026 19:47:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796842044; bh=z9Eu2YJcq5KFo4Ope2fv1GgLud+rNfW1QRXMVMG3bNo=;
 h=From:To:Subject:Date:MIME-Version;
 b=Q68J2SMhmqF/S/Z5vQhCLd0T7rrgE91CtIWUxayzDhzSyQHahS6mFgfWdFwyprBlN
 ZDtBx/6+bhzEQiUfkuL/Wsjr6BOxxfBhtVsg+TMtTml+6LHbpNBlVt+/v9s7w0hO8O
 zMTRzy5ugJCStrUq8Pe9IcPn5lnJVCIxX4fZgzKkm+bFgajKYCsksMYI2kgTt2sglD
 GU4ryHiRMIe7BlP1qFaOiV0D1NvyuS1qKusOylGcCdomB4/8nL3gAkVURUwCT3vE1p
 MNpELKnzvv/cw3wwg2iinlLsend0UZgbPlM+MG1IvxLMmXg9Lwn+0xIyDIFXJGVriO
 R/6hqgflkcdZw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Wed,  9 Dec 2026 19:47:19 +0100
Message-ID: <20261209184723.15908-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209184723.15908-1-giulio.benetti@benettiengineering.com>
References: <20261209184723.15908-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFQPEbtloSC5SnFW1WVQOaZ3u1CC9TyQwrl7bzY31FZyPfzjtFPTzIS1j+RDChDGrw8ttudzlqS+eyzVIs6UpgtmEwO8efx82ql5YwcTwy1u4onSc8CO
 0g+8jT5X4xdpWq/5Jh3m8zNbWAtZkqpwLnoASAzCTzTv+cI75ozCfA0Nos5eEgSNy+JRc+eue4SNsm95M15A2y2/jVUW8Bdt9eNgTrEBW3FLTpZLipwCYeno
 H4hYvUSr3WgoDYLrX0duKAV99EkHwho2PRjXlD9yt/gPF+eH6+2H2qnY90cbV8nP
Subject: [Buildroot] [PATCH 4/5] package/dahdi-linux: fix build with
 CONFIG_WERROR=y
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

When the kernel is configured with CONFIG_WERROR=y, the wct4xxp and
xpp drivers fail to build:

wct4xxp/base.c:1175:1: error: 'inline' is not at beginning of declaration [-Werror=old-style-declaration]
xpp/card_fxs.c:1173:17: error: suggest braces around empty body in an 'if' statement [-Werror=empty-body]

Backport the two upstream commits that fix these warnings.

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...4xxp-Eliminate-old-style-declaration.patch | 29 +++++++++++++++
 ...dd-braces-around-empty-if-statements.patch | 35 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 package/dahdi-linux/0009-wct4xxp-Eliminate-old-style-declaration.patch
 create mode 100644 package/dahdi-linux/0010-xpp-Add-braces-around-empty-if-statements.patch

diff --git a/package/dahdi-linux/0009-wct4xxp-Eliminate-old-style-declaration.patch b/package/dahdi-linux/0009-wct4xxp-Eliminate-old-style-declaration.patch
new file mode 100644
index 0000000000..7c8e3b75c7
--- /dev/null
+++ b/package/dahdi-linux/0009-wct4xxp-Eliminate-old-style-declaration.patch
@@ -0,0 +1,29 @@
+From a694c6f30c2d4db9d2dd2a238999db209dd44dd0 Mon Sep 17 00:00:00 2001
+From: InterLinked1 <24227567+InterLinked1@users.noreply.github.com>
+Date: Sun, 22 Sep 2024 14:14:14 -0400
+Subject: [PATCH] wct4xxp: Eliminate old-style declaration.
+
+Fix a single instance of functions being declared inline after their
+return type, which causes a compiler error on newer systems.
+
+Resolves: #59
+
+Upstream: https://github.com/asterisk/dahdi-linux/commit/fe19b533513a2dbc69208bb3ca5dd4948c72c7b9
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ drivers/dahdi/wct4xxp/base.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/drivers/dahdi/wct4xxp/base.c b/drivers/dahdi/wct4xxp/base.c
+index 2a2d4de..9230574 100644
+--- a/drivers/dahdi/wct4xxp/base.c
++++ b/drivers/dahdi/wct4xxp/base.c
+@@ -1167,7 +1167,7 @@ static int t4_ioctl(struct dahdi_chan *chan, unsigned int cmd, unsigned long dat
+ 	return 0;
+ }
+ 
+-static void inline t4_hdlc_xmit_fifo(struct t4 *wc, unsigned int span, struct t4_span *ts)
++static inline void t4_hdlc_xmit_fifo(struct t4 *wc, unsigned int span, struct t4_span *ts)
+ {
+ 	int res, i;
+ 	unsigned int size = 32;
diff --git a/package/dahdi-linux/0010-xpp-Add-braces-around-empty-if-statements.patch b/package/dahdi-linux/0010-xpp-Add-braces-around-empty-if-statements.patch
new file mode 100644
index 0000000000..900189781f
--- /dev/null
+++ b/package/dahdi-linux/0010-xpp-Add-braces-around-empty-if-statements.patch
@@ -0,0 +1,35 @@
+From 44120fa11e44daf779a04c04fa860465b205a748 Mon Sep 17 00:00:00 2001
+From: InterLinked1 <24227567+InterLinked1@users.noreply.github.com>
+Date: Mon, 23 Sep 2024 19:14:44 -0400
+Subject: [PATCH] xpp: Add braces around empty if statements.
+
+Avoid compilation failure on modern kernels by adding braces
+around empty if body.
+
+Resolves: #65
+
+Upstream: https://github.com/asterisk/dahdi-linux/commit/6cdf7a14cec7f44c6e2003365f7ee184b5ebb6b4
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ drivers/dahdi/xpp/card_fxs.c | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/drivers/dahdi/xpp/card_fxs.c b/drivers/dahdi/xpp/card_fxs.c
+index bb1c169..d4383aa 100644
+--- a/drivers/dahdi/xpp/card_fxs.c
++++ b/drivers/dahdi/xpp/card_fxs.c
+@@ -1169,10 +1169,12 @@ static int set_vmwi(xpd_t *xpd, int pos, unsigned long arg)
+ 			    "%s: VMWI(hvdc) is not implemented yet. Ignored.\n",
+ 			    __func__);
+ 	}
+-	if (VMWI_TYPE(priv, pos, HVAC))
++	if (VMWI_TYPE(priv, pos, HVAC)) {
+ 		;		/* VMWI_NEON */
+-	if (priv->vmwisetting[pos].vmwi_type == 0)
++	}
++	if (priv->vmwisetting[pos].vmwi_type == 0) {
+ 		;		/* Disable VMWI */
++	}
+ 	priv->vmwisetting[pos] = vmwisetting;
+ 	set_vm_led_mode(xpd->xbus, xpd, pos, PHONEDEV(xpd).msg_waiting[pos]);
+ 	return 0;
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
