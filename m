Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610DE606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 22:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=stzTlpyh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 33F1F60685;
	Wed,  9 Dec 2026 22:17:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0oYmyt-Q1bv3; Wed,  9 Dec 2026 22:17:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2F92E6083B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796854630;
	b=nLbSu7nwK0ILHhlBANC/tZeKs+9xSz8MXx0ZJ9xA+s+HJLHLW19ZeqMaU8IlcVuLM+Wf
	 iQ60WzbI7xRNe2O2upGlYeE+FMX1Cp86ZlFCNrt7mtjvMT1HF4kwEMBQDpLyd8LpYciwf
	 VZw0fp/TyaYLM4feeUVKiRsn5Jk/oYdx1aYEn026mEWIXcul8wGT459O0+jWnFRGNX+4+
	 JdJQw2cpEFp5FSNEQO01mVDWgw4ruLF8B9vjAR28WigwCUKz1fMs3rfSVjHr3CYdkI+kU
	 FXRDP7tN49CuTRmmp7pPuKMP/zfqkTm0RLtnP0NazpZenmJB7oSgX5/INYGDQn5BlHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796854630;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=oXpeVOmf3mNZHQFvjBbWdMQ5GxFGM3n9zS2QVCcFRqI=;
	b=dzZybgpybA5H6eY1kSR+l7hKK6eyh6H7URgH6QiTRcckCnhNDqp16DpOfiw8zF7fmC6m
	 iug5y9o3gPBJ2n/4csqfk98GkQuXzfxktYUEtq/AECPgxY+5pS1HDXpzE8h1+hdtttE7k
	 hydmT/ERmEY3fsOZPz8hCaGZaZd8RbuTtLZTI3vy3gNGbgbP5KhsY8IxkGs4tq1blmSoM
	 Wm5ItqGtidQN0s4hVVZjOd3H6FolRD7K0Ydifor0xxxZCQ/XGRFoRXfRySBihsNPyOB9H
	 HwRqHqkArjr/QsZe2HkpncWIj3eZRU+uBFSkJJRgAyi9Bu1V4yqATM+XBFUZc187oyA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796854630;
	bh=oXpeVOmf3mNZHQFvjBbWdMQ5GxFGM3n9zS2QVCcFRqI=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=stzTlpyhu85fRsPZ7LfMBRg1P2pE05Ct/rx0HM15jRsXn3fm9EEnbckrOT59/mHvW
	 40pR8TBMZegXGhp8G4zz3Apb/IWiMVYNLj1R8BJ07XhBNrjA4r+5YnUMc3+w6r6pQI
	 7znPxQC4ArjK6j140Qom14H4I6Bd0MyJqW0feAyXjbdyBhvf6d/jdCK9rDEWwI5SFe
	 77GFyvl0FKxCoO4a/0FFn5OOVx9Mqyp/ycqiBJ6RonY2qGjKO3NCTEF5nGB1cAzKqA
	 erWeINCuKKPT1v8Ii7rtlqIlQPDv1/DSs4LsQS4zV5K8q/vOk9BHZgrG2KD7/DgugI
	 Ipb5h8VhRTYpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F92E6083B;
	Wed,  9 Dec 2026 22:17:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 62C8B426
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 22:17:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 460F840C1D
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 22:17:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lAISDgGkBiN7 for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 22:17:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A1A3540C44
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A1A3540C44
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 22:17:05 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796854623; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:FWbmQqieoaO6xw9XLchuwgmwGnph
 E3+quKY31lEd9ihsGxL3z9FEhzeBKPB4biR47lBc3U3nlwaksMbXh4MBfwG3G9x83Q0REqXZ3Bj
 pDWjTn0rYUIeF3oHsv2mL+BYRrA7qlhGtT0WdLUcLYebwK34l3HwjZrAcjpQSpt7cp/I0Gwscek
 8vhPlUS7wQxuYI9/L6UixEF3mWDfO/6N/jlZ/l71FySz7l1lcLybob84ICHZN5qz+3ihh+ITUFJ
 mLAaDnlrU3dtC6ZbGnexu1reEdNvPs+1pU4kvZ+N+W3WFTWD2WlDPlySinJWP732vz5eaA7dMWs
 SpFqlfqe+Qzx9g==;
Message-Instance: m=1; h=sha256: QqVB3/KwaWKHbcaK/eeYkwawl+8QHKby6vqv4rXyJ9A=:
 1hhAXooAAAiRB4QGJLM8sTFix5CR3TJ3v+SXng11kPU=, sha512:
 WKSVVfk+ko8Nkg8vN4Y06UqwnaE7vzS6nXoznoqkBOVa7q4XWJBA+mDFYbVtpogPGGSsgdDCIAI3UDjQXauLlg==:
 ZgomDul4hmTg0mgyjsNTuXLPUeVY43yiyxd0pcuB57y1BEDh9CXxAuV2RuPJ2PcogX+Riu0Tq+Di19X+Wgj+Wg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MN5eR-1xtmAM0hhl-00SbRd; Wed, 09
 Dec 2026 23:17:03 +0100
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>,
	Peter Seiderer <ps.report@gmx.net>
Date: Wed,  9 Dec 2026 23:17:01 +0100
Message-ID: <20261209221701.996366-1-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:GBbsJ441oKqiRtGYRjd6anFhF/TNty6b2t6B8TqItKPM1je/N8H
 0NAKhmOYjF9KHjseldlQKWMAwrkcqBhXVCI+uWyyttRQ6zRGCbFm2ym0g2VP54r0K3sQ7iJ
 mfXMslpYbb+MHlsshmni1ZhtK3cOCAYSgaWKxfthtfGJ2kfc6O5LreInIOtMV+8b7jJ3dRj
 UVKKQBKtsSj48/A/tKoaQ==
UI-OutboundReport: notjunk:1;M01:P0:Ag0lOUPXQ6U=;YU0mbwuDp77fnsnronhfpyEWzhY
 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
 nVRscOb+Ascu+V8WBDhOtJM7
Subject: [Buildroot] [PATCH v1] package/apache: security bump version to
 2.4.72
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- bump verison to 2.4.72 (for details see [1])
- fixes CVE-2026-58577, CVE-2026-141404, CVE-2026-140065, CVE-2026-138785,
  CVE-2026-138782, CVE-2026-137884, CVE-2026-137827, CVE-2026-136280,
  CVE-2026-135118, CVE-2026-130902, CVE-2026-130807, CVE-2026-128881,
  CVE-2026-121991, CVE-2026-106165

[1] https://archive.apache.org/dist/httpd/CHANGES_2.4.72

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 package/apache/apache.hash | 6 +++---
 package/apache/apache.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/apache/apache.hash b/package/apache/apache.hash
index 23a61ff530..8ee6e8e5a2 100644
--- a/package/apache/apache.hash
+++ b/package/apache/apache.hash
@@ -1,5 +1,5 @@
-# From https://archive.apache.org/dist/httpd/httpd-2.4.71.tar.bz2.{sha256,sha512}
-sha256  2bc5da5a33c247341de082717d4ebcb5cb49e8b73a05b7fddf7d5d6dc2f8de62  httpd-2.4.71.tar.bz2
-sha512  b0eca2692e7672226e9b80e21ad64d7eda48bd5f3a1b774e3719baaa8a38e618e0ba5a9ea4fd077db306699d6b77d4b122a1f5fdc330a105d29ce6fc96ed167e  httpd-2.4.70.tar.bz2
+# From https://archive.apache.org/dist/httpd/httpd-2.4.72.tar.bz2.{sha256,sha512}
+sha256  da1f6afbe82a8f4425a0b1990c7faf1f8dc0432e12ed540680c6d9054ec37051  httpd-2.4.72.tar.bz2
+sha512  c5f9e8b7e6c3c7ea79125ded7c6b45398fa55193d417266be71dbf5309622a6198e3412e4d83c3a2a72b474bf4e16b4e29fa7e9753406bde845873a45f0502a7  httpd-2.4.70.tar.bz2
 # Locally computed
 sha256  47b8c2b6c3309282a99d4a3001575c790fead690cc14734628c4667d2bbffc43  LICENSE
diff --git a/package/apache/apache.mk b/package/apache/apache.mk
index 6db0e06a4f..e13b52f304 100644
--- a/package/apache/apache.mk
+++ b/package/apache/apache.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-APACHE_VERSION = 2.4.71
+APACHE_VERSION = 2.4.72
 APACHE_SOURCE = httpd-$(APACHE_VERSION).tar.bz2
 APACHE_SITE = https://archive.apache.org/dist/httpd
 APACHE_LICENSE = Apache-2.0
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
