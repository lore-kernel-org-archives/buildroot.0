Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F19606A321
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 11:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZyddIeYq;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AlRSA3U6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D4C738108F;
	Sun,  6 Dec 2026 11:40:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jsyhASLknAnl; Sun,  6 Dec 2026 11:40:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4BC838101C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796557235;
	b=XujVZMaiNcQPBVpiXGBkaVrAbBIUcjmcak51Z7LQu42Q+jQwfu7GviQ9snNZuu/3morR
	 1zjfjZLoXIgSVdPnOqSupseqWuRgIZBubXlrJVCjyqF/mkGy+VLNLkaQyfTSN3xf1j0Qx
	 LpFYB6we9JFpcwwtUHWw+5BmVJiDY+dhUZZL/fq8pDoCC5wHWmxtFrK1PYmFiISWpc7ft
	 Ct9BFeZ4E1DIlMvMMbj2Z4k164f610dZhAAcBBJYs8JvrLrYM4ep2x/GfwoZnIbk83GSg
	 Hpu7wL2iWfDwbs6xM71i+YEfyxMj1TClW9+NQDDAEO5I9DHDmj8Ub9IP/rwhfi4B92w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796557235;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ewhG4StW/R13qMa27gmzYi7Z18w3+28tDf+QoW/Ipgc=;
	b=NPb1aYWNLgUfvR43M26vneKqAoQJEstpD24NGx84kjJKmqKuWI0jnf/qQNyCZtsI4/uQ
	 uVPQXJPTdjeNZ8/UOOGLEtkjJGbCqLXM8bmlXer0La4JhN9wmrXn4v1qjfT692KXcOt5x
	 tTBm6CXfl0xF1RHRH4sjOO13+Is780Pnq5OdWgBj6/sQzLYBEFLDyN4KFU51M/JUFWFbM
	 lT0wX7HI8bexEUrsFWhh4RDzHefZwLIKv4hJrRnrV1oqhkFCTTy4+INhpDQnj9x5tG89b
	 t0qb+fUVetsjB0PNVp+mHuiuCO0NkFg35CkmZ5Sm1/HJK6xB+NshKrMyi0VyCB8EQRw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796557235;
	bh=ewhG4StW/R13qMa27gmzYi7Z18w3+28tDf+QoW/Ipgc=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZyddIeYqRPEWsNcpmX7LmpRRDICTPeJ8Cw+ZtV4re2YX+uaIXlgH25KyUBrKOoCuY
	 frZYJ3C3pTUwKPbFBIapLurEG6w/fq9YnGW2CjJ2tbw58Jd/B/jodSi4n6R8STr8Q/
	 nHl5kOAkpZCXfbnPcBowGSW02CJIQHC1xSGfIGkT42x+qKCGo8t3RKQVQEbXe8k3F7
	 0sYqyKqMhtwVflUrkmjWOx9o91yUPgCBjNkJtSgXpTqOHVbwlBzvxfRl6fvMxUBGpc
	 L3wFTTuhL1go6bV4u/VF5tfUTwAqQKiYJ1DholDFgqXtzLTv+8CcA9BxiPs6BBWtQm
	 0Ofd9GPlox5yA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4BC838101C;
	Sun,  6 Dec 2026 11:40:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 02E1C158
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 11:40:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E73AD6061C
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 11:40:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4ZPY3brX-dQJ for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 11:40:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7BEAE60614
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.102;
 helo=smtpcmd10102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=AlRSA3U6
Received: from smtpcmd10102.aruba.it (smtpcmd10102.aruba.it [62.149.156.102])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7BEAE60614
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 11:40:30 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aAbTx14T5W41baAbTx68Cn; Sun, 06 Dec 2026 12:40:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796557227; bh=Q1VCeHjSr3n0qCtGvOn6ARlKlX0UFPg7zd5FaxKit5Q=;
 h=From:To:Subject:Date:MIME-Version;
 b=AlRSA3U6LzWvy79AYeTgw6/t3LKOX9XjA+0X2u6/VQQKObX55dqACSjWRBVZ/ufAN
 ZEiPO81+s/nMYvJ+GMJ8EUWMe/wt1qp2Uk4SfOKPGu6DZH+dhEX5S8s0Pb5ypiaN0d
 pmOth2nPzMjvDXN4RcaBIFk9SE7TVvAUhEEozxQ7Vfz+9jURdJ36hQuPWjK6YH8JLZ
 /KIX4Qe0jO9IuqvkC9Uw8qhT0I5IqRWn5Witozx486crGzCDXNa+UIFFQdHkOUhCg8
 FXM3M8UoncZ9GxeL8vNliJ9zmFbnVptkFK+FefzBEBoopLXRm8W4yibHnpxAdxRyiu
 PGI1MTy8YtypQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Joseph Kogut <joseph.kogut@gmail.com>,
 "Claude Fable 5.2" <noreply@anthropic.com>
Date: Sun,  6 Dec 2026 12:40:27 +0100
Message-ID: <20261206114027.1906567-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFWSquf79T0xoDNqkk0u1dwizko9/RB/lYMaN6wPZZufwPfxvexwzPSABA2+4v8KA/oHdddT+SuLb5OwGq2Sje3nsYzqrjRpNiaj6R+ZFyMOmkQAoxF7
 bY4lSifFLm/Xn1xrCBR9u90RqX1ATqBYWgAiCA3q6uzKoxrKFknlGLjMI2eeE5E+s3vP08kBtvItBrniSKaPLpwBL7QaxKAh7+PAsng0RfsDWlnMczIx4eWm
 Xihuy8f6+9I1lw21joBxAZpeRyGYUTC3O3Ey4spUw789bp4lj1+F1gf3RYxDxY2aQncOoYeNq1w618TJUEHjlc0XFNz9YOcBxRSBbiDS2MeW9y6tNiy1cdni
 4ss0Ka+F
Subject: [Buildroot] [PATCH] package/libnss: bump to version 3.135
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

For release note, see:
https://hg-edge.mozilla.org/projects/nss/file/NSS_3_135_RTM/doc/src/releases/nss_3_135.md

Assisted-by: Claude Fable 5.2 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/libnss/libnss.hash | 4 ++--
 package/libnss/libnss.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/libnss/libnss.hash b/package/libnss/libnss.hash
index 8ef25447e0..363b47ea68 100644
--- a/package/libnss/libnss.hash
+++ b/package/libnss/libnss.hash
@@ -1,4 +1,4 @@
-# From https://ftp.mozilla.org/pub/security/nss/releases/NSS_3_134_RTM/src/SHA256SUMS
-sha256  bb3b300b457f44da9a9486917c3b33bbc5935ae3cdf60aa759a6880889439c50  nss-3.134.tar.gz
+# From https://ftp.mozilla.org/pub/security/nss/releases/NSS_3_135_RTM/src/SHA256SUMS
+sha256  47d7eee0f01d71180545ab3f20b55bbfafca7420ae764b2e0ef3cf5fbf93f819  nss-3.135.tar.gz
 # Locally calculated
 sha256  a20c1a32d1f8102432360b42e932869f7c11c7cdbacf9cac554c422132af47f4  nss/COPYING
diff --git a/package/libnss/libnss.mk b/package/libnss/libnss.mk
index 0160b3628d..205a1b96ee 100644
--- a/package/libnss/libnss.mk
+++ b/package/libnss/libnss.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBNSS_VERSION = 3.134
+LIBNSS_VERSION = 3.135
 LIBNSS_SOURCE = nss-$(LIBNSS_VERSION).tar.gz
 LIBNSS_SITE = https://ftp.mozilla.org/pub/mozilla.org/security/nss/releases/NSS_$(subst .,_,$(LIBNSS_VERSION))_RTM/src
 LIBNSS_DISTDIR = dist
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
