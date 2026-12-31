Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB36606A683
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 16:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=g24ClCJg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Z9zrg0go
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2595F40637;
	Thu, 31 Dec 2026 16:06:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zpeec39GU8Jp; Thu, 31 Dec 2026 16:06:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0D9CF40608
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798733161;
	b=XdKNRIztoVj+hauFAhXtVgHg3SfwUZcI1VVgIes39fGAw5AuGP81oZt0I7NnJIoOBdps
	 38Ij/Gasbvhad8R8rInwCUgLVVPeIzNPKY4vHv4fQVkInx/eP1A9gH9q+vHTrfCNoM9U7
	 fhwxiBd0+RhH2J+CPoPduJrW1qoPE723jJUMdcBSvBmsfKpNbquPYgqCV/s7MFC5Gg1Rq
	 UwtBUsmwaQtuEOoYGE2jef0hLUS0pFf2Pq0VwX2tsoS7Y2/lCqwYo4nfOJ7sVJZlkCFST
	 nR/kcfZczhlaKXnhhLUjDe+87ZOKhfmayVZzbrG9mdDjUnjI9ENMpWE6zIAKiYeUCdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798733161;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=otVT7eMjdXqMnATBMyH1dceo88COkQBrrW5Vym5drc4=;
	b=cD8Ow3PSmYPe0ogdBAAfrftNIZYTKpJxfFt7nhI/xIRXrJ1U5NeW2k5p0AFLZG24bSvi
	 mCE5HSPf9F3xUw01cI5fmmP0V5zf0kz7Hwwn6oPn3506kma0/BrgmcqawAH90iKf19bUR
	 Uj7G1JChOtWIj8JRwSHYhzrHMTozHiY/mEYcLHVyPpEMknkEWSZAnT48ezO7tHGpr3O1r
	 ofH7bk5jxIZAWMXvCrFFwYlnQOZnPTQhVe+4ubJq2Elo8K2Ui73jvibuW2UE7P6ZkNTN2
	 LHPxIc9z8lgTXtPYg5n6jhorIUxPicvF8kIBOJlSr4oFOn1UfQV+bfnA7mGHlwnYt3A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798733161;
	bh=otVT7eMjdXqMnATBMyH1dceo88COkQBrrW5Vym5drc4=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=g24ClCJghWhlYLzZ2cketD8iOoHxemHc8SaGG2WH70G+g/Wj+yA1iDXv5sVFhW6Hj
	 x0txPCSkS0hF6l289aGZ8lXu8GRuqnsE1x7jqsr4DnU+dOUoJqLWoBSsSvMVcpP63P
	 CGuJW1fsQe+ntB8uO5W6Bm/oa5htY9FSvhz73N4ZtbM3BpELm5rMf1PVc0AtOqiAAl
	 2Z/iP+GjlZDVI1eU4xREA/n3ygvj04LJeWPUZV/KfisSxV6ma0hCo89X3Wf8W+R+2o
	 hYZ0yXQh4+OfsZQJNdVQLcRA1/Oo5O/Ogx557buesPFiAjkJF5lmjWKC1j7UY6msuQ
	 syJa4/Am7WToQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D9CF40608;
	Thu, 31 Dec 2026 16:06:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1ED1A448
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:05:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1053080BA9
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:05:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QuxkgrZHzMrd for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 16:05:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B21E480B95
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.177
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.177;
 helo=smtpcmd15177.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Z9zrg0go
Received: from smtpcmd15177.aruba.it (smtpcmd15177.aruba.it [62.149.156.177])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B21E480B95
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:05:56 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id jIf4x8eAR75O9jIf5xbwjH; Thu, 31 Dec 2026 17:05:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798733155; bh=WV8qpEfqnCAydgGbUBapeqSg3y+BR0nl68jdTAwgelY=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=Z9zrg0goPIjOT8vbfdDZcyzneZlgfjZ5e/hvKRCY98o2KqQkdaVUr+6aJVx0aM18y
 aILAXmeABEp/J9sbt5GKxR4kJFQ8wzt5GSzhwGpvAhqFbkmTsOG/MYhy57JvutMXgn
 TZ8ESDYbkjyeQh20p1TGvSFCT845GUBhxq296I1D5CxrP/dmSy4ZaXn0YeylaTeiqo
 cBMQ4dtYSpkOlr/l1xP5Eg3YykpbrhXM30fBMQ6NCvmxJC1ETv4hGlnBLMvRsr3rwu
 yB+e7/VcyVXub0cciTZxAarifJHtXKAsrdYv+2+HX6UGkyXHntx431+nUyZkKOAzmr
 /WGRUE2Z2Rs7Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Julien Olivain <ju.o@free.fr>
Date: Thu, 31 Dec 2026 17:05:54 +0100
Message-ID: <179873315493.813190.14378481379525811461@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfF5i2VpOq73JC2xgqNhb/Wj7ZSyWULy5ER2DIrEEjyXXVtLbOZdNs/8q6LnOtDAlRmavnDv2M09cGv8VCvigeVtvjatZ9UAYG/+pC+5RuJvyPqjkf1Ol
 zfgbb8McJCBuUDnHN3gjrEuE9puH8L2uY+zPK4rM9COorWvYA+yaOkjDx/Luhr44F3UY2SNowzl8eawyT3GZwQoq14RSqFAeIN7PeVhFotVaDwZTgJoGBiIo
 elTs7xVadvbyc0YLo12EpgmVNs9H+7cZCX7bnp8sGgc=
Subject: [Buildroot] [PATCH] package/oath-toolkit: security bump to version
 2.6.16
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes the following vulnerabilities in libpskc:

- CVE-2026-109117: PSKC signature verification bypass (fixed in 2.6.15)
  https://oath-toolkit.codeberg.page/CVE-2026-109117.html

- CVE-2026-160970: libpskc could use values not covered by the PSKC
  signature, and crashed on empty StartDate, ExpiryDate or KeyUsage
  fields (fixed in 2.6.16)
  https://lists.gnu.org/archive/html/oath-toolkit-help/2026-12/msg00002.html

Version 2.6.16 also fixes the build of pam_oath with static libraries.
pam_oath.c is then also built without PIC, and used struct pam_module,
which linux-pam removed in version 1.3.0:

  pam_oath.c:579:8: error: variable '_pam_oath_modstruct' has initializer but incomplete type

Release notes:
https://lists.gnu.org/archive/html/oath-toolkit-help/2026-12/msg00000.html

Fixes: 7334d8169766 ("package/oath-toolkit: new package")
Fixes: https://autobuild.buildroot.org/results/804/80417fd62e49ed2a903c9429ef14f47e70c18d10/
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/oath-toolkit/oath-toolkit.hash | 6 +++---
 package/oath-toolkit/oath-toolkit.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/oath-toolkit/oath-toolkit.hash b/package/oath-toolkit/oath-toolkit.hash
index c45923926d..1fafc897ea 100644
--- a/package/oath-toolkit/oath-toolkit.hash
+++ b/package/oath-toolkit/oath-toolkit.hash
@@ -1,8 +1,8 @@
 # After checking pgp signature from:
-# https://download.savannah.nongnu.org/releases/oath-toolkit/oath-toolkit-2.6.14.tar.gz.sig
+# https://download.savannah.nongnu.org/releases/oath-toolkit/oath-toolkit-2.6.16.tar.gz.sig
 # using key A3CC9C870B9D310ABAD4CF2F51722B08FE4745A2
 # From release announce:
-# https://mail.gnu.org/archive/html/oath-toolkit-help/2026-01/msg00000.html
-sha256  8b1da365759f1249be57a82aec6e107f7b57dc77d813f96dc0aaf81624f28971  oath-toolkit-2.6.14.tar.gz
+# https://lists.gnu.org/archive/html/oath-toolkit-help/2026-12/msg00000.html
+sha256  d43ec8f97e6eb1b43bc07e0a6ae62f355c52eb2d4433f3321d7631bfb457b8f7  oath-toolkit-2.6.16.tar.gz
 # Locally calculated
 sha256  3972dc9744f6499f0f9b2dbf76696f2ae7ad8af9b23dde66d6af86c9dfb36986  COPYING
diff --git a/package/oath-toolkit/oath-toolkit.mk b/package/oath-toolkit/oath-toolkit.mk
index 8dee1feb00..cab5d37c0d 100644
--- a/package/oath-toolkit/oath-toolkit.mk
+++ b/package/oath-toolkit/oath-toolkit.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-OATH_TOOLKIT_VERSION = 2.6.14
+OATH_TOOLKIT_VERSION = 2.6.16
 OATH_TOOLKIT_SITE = https://download.savannah.nongnu.org/releases/oath-toolkit
 OATH_TOOLKIT_LICENSE = GPL-3.0+ (tools), LGPL-2.1+ (libraries)
 OATH_TOOLKIT_LICENSE_FILES = COPYING
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
