Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E63C606A336
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=q1hRAyGN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Wg6QJ5Z5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 121AC40D60;
	Sat, 19 Dec 2026 10:28:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EPBQdSEjs6XN; Sat, 19 Dec 2026 10:28:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DED8E40B61
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676100;
	b=F80UQMcvnICDa9NKy8TUItoADf8s/HoFZsFmwplcksani+DYfNOwIOF7ixHUK4X3bZql
	 DKCbXoIvosCc98rhLofaDDQZhJKz9pqe9Cf9WaTpYHeD2c0Enq/uOKVvvpjgGvPALFaIH
	 mDDyXeHyTBzeaWmXTaShi0nR5a8z+f20mVlHXxMcrJbXCGmZLuRNLiw+2cuYCMg4/d/oC
	 FxDNAd7ymjw6oypLJvdxQi0pVSUpbUCZm1W7jrTRy4Bvg38uMNwxlNWpYDM+XqMZ+Fz2h
	 2vehF11AXm78FwZWVgs8NbB7f3ogBfmtYyoD10NOLZdfki9XN9/10WJHFYok2idyCGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676100;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=eHNmA1/WRreralLFxsoZTAeGS+AKmjCt/ZkWiyX+xfA=;
	b=m+d0FZknLLpsjMPiTXTOIn0QZnAxFGLkoofXdPCp66cDPhiAcga//RHTVhK/wC2reY2p
	 Vw9FGg9Bu/YM/VkUPPpuBXYjvK2LR2EAiybHesZD+RuwR9nAUjL2gP0t6FMhO4yBowzmZ
	 I4BKYYzWoTHodzyCnulEkpediiW1Ox2oyythUFdmQdtBOnXCF9EC2iRu6NkTMuZ9iK9Sh
	 Zj4bJf+Qac7ebYx/4BA0oFoNEUwREAvMlEKsnMtCjQQpUNgLHvLhFbCWnXwVe6XNarqrI
	 /zCH8QRSbDigOMNni2JuQeb81zOiI5Uadak3a9TqBYK5OTOUOhPcduxtl54VvsLjZ+Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676100;
	bh=eHNmA1/WRreralLFxsoZTAeGS+AKmjCt/ZkWiyX+xfA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q1hRAyGN9nuUKp/7M/tyKWBaNVq9/dPTRBd2NPL25R9bF4h8SBDj85TF+HHq5LSSl
	 ZOhNW0c2nQqdvRsH+tYh29ysdnJFPV7cARLE3CSxKspdOYwioezzD7o2Kf42XlG5w0
	 W9ZNFknHJvNYrGfPy2wPYOw6bk6Nk3PplI0cuUSrTfDJ1ZIGJcT7HeU3ufVVjKYAz/
	 73YzbY/qyQe2UL0peeggEnklTQFqYpXJUJ25U0eEaAtlfCGTqOOXN8UE/LX8OYSsAO
	 Uf3sbsX53PDX1g+loTG+QyAR5Uf8w1t7pKiwTn1umT6c+8MckeHlJYyQdCm9W+XsdS
	 S7fbaVOtMxrPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DED8E40B61;
	Sat, 19 Dec 2026 10:28:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DBFA9E4E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C15F282123
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wXw90QmO1S0z for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:28:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A8BB08207D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Wg6QJ5Z5
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A8BB08207D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:15 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erffxsgFAW4WderfhxMscQ; Sat, 19 Dec 2026 11:28:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676093; bh=zwkBqi5/5PfhenQFW5mwtfvZefHOSDvotNOPQaaLw2k=;
 h=From:To:Subject:Date:MIME-Version;
 b=Wg6QJ5Z5Vqw83/HM15hfrztwjhlugicGm1EtzKtAR1anE3zL5pUaid5Ct/nlz0WxI
 MIQIlLouwryYTXTCI6CQYe1doxzDgF5hbbC4Ty0OQ0G5mlRWhBAUdLq37NcfOzb6mc
 9sEmRD68wjDuUeVoOfqhOtgWT3NdJc9kjYrJvhlmpSI62pWHfQAtdk9ZNb7NkQL2dU
 xO0VzPjifqQrmRRif8CztlFGFVTXm8HHQTox8YYZm5mf2M+spfYR/qoI1BkLBetdYf
 mc0fIL5FCvMKrgtc6XEaZRS7eI8n8ZxrPfys++N3iEwgKUPbJdl4O9qH8wVc/MynTJ
 jzmOPhTlYhXyQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Julien Olivain <ju.o@free.fr>
Date: Sat, 19 Dec 2026 11:27:54 +0100
Message-ID: <e863d7618fd56c1307a883500365596fa8503aa5.1797676041.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
References: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFeajAYySbKXcT1IIuP3ROmn7vVcILWrVAl4GMibKrj20zAIwHaZollpu0dL4n5fhTRNifmw8rqoRzRE+xDfohL9NtBjgEr7zxAI1IQrMxbwfHf07y/b
 TCgX2VfZq0jlClDefoULtYh1ICLhoaXwXzsU2t6kYwNGZ32IrfQu8L8rsh9ad4D/BDv6LUcdUMPkxTrao7XTf8S/HlgSAthu3V7rGw5hKez4p/UMokP4uDK6
 yrV/dVfqjC8WTC+OOX1OWg==
Subject: [Buildroot] [PATCH 04/15] package/oath-toolkit: fix build with
 static libraries and linux-pam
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

When static libraries are enabled, pam_oath.c is also built without PIC
and then uses struct pam_module, which linux-pam no longer provides.
libtool hides the error, which is:

pam_oath.c:579:8: error: variable '_pam_oath_modstruct' has initializer but incomplete type

Add a patch to drop the support for static PAM modules.

Fixes:
https://autobuild.buildroot.org/results/804/80417fd62e49ed2a903c9429ef14f47e70c18d10/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...oath-drop-support-for-static-modules.patch | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 package/oath-toolkit/0001-pam_oath-drop-support-for-static-modules.patch

diff --git a/package/oath-toolkit/0001-pam_oath-drop-support-for-static-modules.patch b/package/oath-toolkit/0001-pam_oath-drop-support-for-static-modules.patch
new file mode 100644
index 0000000000..e218bf9b12
--- /dev/null
+++ b/package/oath-toolkit/0001-pam_oath-drop-support-for-static-modules.patch
@@ -0,0 +1,69 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 18 Dec 2026 23:59:26 +0100
+Subject: [PATCH] pam_oath: drop support for static modules
+
+When the static library is enabled, libtool builds pam_oath.c also
+without PIC. The code then defines a struct pam_module, which Linux-PAM
+removed together with the support for static modules, so the build fails:
+
+  pam_oath.c:579:8: error: variable '_pam_oath_modstruct' has initializer but incomplete type
+
+PAM modules can only be loaded dynamically now, so drop this code.
+
+Upstream: not submitted yet
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ pam_oath/pam_oath.c | 25 +------------------------
+ 1 file changed, 1 insertion(+), 24 deletions(-)
+
+diff --git a/pam_oath/pam_oath.c b/pam_oath/pam_oath.c
+index 204df40..6fd258f 100644
+--- a/pam_oath/pam_oath.c
++++ b/pam_oath/pam_oath.c
+@@ -33,11 +33,6 @@
+ #include <unistd.h>
+ #include <errno.h>
+ 
+-/* Libtool defines PIC for shared objects */
+-#ifndef PIC
+-# define PAM_STATIC
+-#endif
+-
+ /* These #defines must be present according to PAM documentation. */
+ #define PAM_SM_AUTH
+ #define PAM_SM_ACCOUNT
+@@ -59,11 +54,7 @@
+ #define DBG(x) if (cfg.debug) { D(x); }
+ 
+ #ifndef PAM_EXTERN
+-# ifdef PAM_STATIC
+-#  define PAM_EXTERN static
+-# else
+-#  define PAM_EXTERN extern
+-# endif
++# define PAM_EXTERN extern
+ #endif
+ 
+ #define MIN_OTP_LEN 6
+@@ -573,17 +564,3 @@ pam_sm_setcred (pam_handle_t *pamh, int flags, int argc, const char **argv)
+ {
+   return PAM_SUCCESS;
+ }
+-
+-#ifdef PAM_STATIC
+-
+-struct pam_module _pam_oath_modstruct = {
+-  "pam_oath",
+-  pam_sm_authenticate,
+-  pam_sm_setcred,
+-  NULL,
+-  NULL,
+-  NULL,
+-  NULL
+-};
+-
+-#endif
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
