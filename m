Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D38D606A68B
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 15:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WeRqefeP;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=yUncCLqH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BC37860607;
	Sun, 29 Nov 2026 15:13:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PPYde42fGBnS; Sun, 29 Nov 2026 15:13:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C9A2B605E8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795965215;
	b=GoWDvqYY1otlPq8MSWZfRCB/3qShsapUWG/F0lgNji3bDiSKYmSP6Qe+o1/GA57QgNOf
	 u1RQfnOnseTX0G8BmuEDcMNAjAE5mK20z1yMCB/ImGTvp1c/28wDvJWxjXhk8HSAlMi1T
	 Y6z10W9AUqQBxt+vxHAYmMJFa3nHvTXrxDYRcbWTswHLT2syfPWGAk586m+HVDEIo5TOE
	 MHrWulEWHRkSJ1QWk0EQQ5dwY9O8bHG7rhale/UOej8/4VHjL5JHx5AFm9hWflEMdYqSo
	 x144mQDKtlUGGofRxbCoUBzvghiggUBR50BVoTAXg/EbarEOwRfLHFapgRgudLDJQww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795965215;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-MIME-Autoconverted:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Jxj3Su72N+NOuW3/8U4GKebDidgWg4yoCzk3Oi3B/JQ=;
	b=q1WPvA6mbEDnjra3z1sWo18kagXF4ogaZ0zhNyL5KXCrLe4Gew3pR8tUIy4WOBAdP1mD
	 rifCe9ru7gOiZHzTEceWLTP7k8qPhV1qG4Fk/zUpDYxajcrhV7orDInSzXdCAd+JfZht6
	 MbqmNtm2QtDCJu8v4OsLxwLY+M0OufVyX8ARANrbIG2FFXkghDqusxDSDHUZ5ZUXi0iDN
	 1G2mMz6J6SzCJBGXOlbMHRwt3IRoMPLN9n8CoMI+3KFjcAgk4/aMvgwurdQ6OGTE5k9F+
	 0RbyR8Bp4eOiA3I83lJA4b0FmZB1msul03QvLu4Av+v4JkuoxYCszK/6aS9tYaRcN2Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=yUncCLqH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795965215;
	bh=Jxj3Su72N+NOuW3/8U4GKebDidgWg4yoCzk3Oi3B/JQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=WeRqefePU0TSzQcXXA8DWHDrLkpGd5RyAn6qV1sVK9D/T+J6v50QOeQTKKH1fezre
	 9bAXB865cZgmu9a0UuXMDgC9spzMfq3OyQCgGJoPpCgyjGlWuphxZhd9gR/6gSQaZq
	 0SfBg5TzU9Z1AfMtbrZ+7PR4KdglwQXBOlXTwLtsXo7MoFK848il//U0uWFziV4mFt
	 4olOETyRN0G86Fj0cirT+bqOk6qqp8fVflOvNOd86geZn2JNBuZhgTjUsH8aB2tbmQ
	 GhwM6QAOGiL3e81Mhk30gJ6pFdkghcjycBuXXMTqGtfWusTLoh9kjUlouKWs/5prhW
	 /eFUDAjUo5frg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C9A2B605E8;
	Sun, 29 Nov 2026 15:13:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 30F582BD
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 15:13:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 16C22605E8
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 15:13:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j4NXswrjuP53 for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 15:13:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CA7F0605CB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peko@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=yUncCLqH
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CA7F0605CB
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 15:13:31 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=yUncCLqHZl4Xn/vlwVtS7d/Hn17ReUSbHosr9QOE8oVswsv3Ap6liaTwqd6+RNl3G3wDS8W9KIIUMH1xINo7g6pepD+UkRv4UknRkTp7+fOSuqCx9C3HYLny9db9sW9UUbJS+C8XZDIL2zn+GQpCEY/V19lrOU7ZrQ0XkPA7T1/U+9/pPmhnvRfHu0fAM30s0jfta+TX4eo5kL/WTZE7fGXi3boCMX2s5AvOkbvkwPa2n3+QxxIVHFRWJIKcxUKfMS1gJecW/CXpp/c45c9DcdTLKEfgmF6sldhXiL5X9ViQ1M4qOupsDUkV8EE8lRSFenKCK3aRWRqmSUOK4T3iRA==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=yX91CfI79hZ5/9W3KReKRhU0TnJjtG3iyM4o8roKodg=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 197017037; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 29 Nov 2026 15:13:27 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peko@dell.be.48ers.dk>) id 1xXgak-0000000216b-2SYR;
 Sun, 29 Nov 2026 16:13:26 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: buildroot@buildroot.org
Date: Sun, 29 Nov 2026 16:13:24 +0100
Message-ID: <20261129151325.480893-1-peter@korsgaard.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Subject: [Buildroot] [PATCH] package/screen: security bump to version 5.0.3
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From the release notes:

5.0.3 is a security fix release. It includes only a few code fixes,
types and security issues. It doesn't include any new features.

List of fixes:
* Fix use-after-free in FreeWindow() when a window has several
* Fix uninitialized buffer with padding escapes
* Restore rendition attribute modifiers (bug #67154)
* Fix off-by-one in resize CheckMaxSize guard
* Encoding fixes
* Manpage: correct rendition syntax and examples
* Security: add SocketPath size check

https://lists.gnu.org/archive/html/info-gnu/2026-11/msg00007.html

Signed-off-by: Peter Korsgaard <peter@korsgaard.com>
---
 package/screen/screen.hash | 4 ++--
 package/screen/screen.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/screen/screen.hash b/package/screen/screen.hash
index f030e45490..6d38799762 100644
--- a/package/screen/screen.hash
+++ b/package/screen/screen.hash
@@ -1,5 +1,5 @@
 # Locally calculated after checking pgp signature
-# https://ftp.gnu.org/gnu/screen/screen-5.0.2.tar.gz.sig
-sha256  ca9a2c7e240919bc7ac12124593ae4529bb4eb5f7349d8857829b7e3f0b3b332  screen-5.0.2.tar.gz
+# https://ftp.gnu.org/gnu/screen/screen-5.0.3.tar.gz.sig
+sha256  941c98ffecdca4bff4bbd1cd6f08fbd18967353affc46521040a999dafbd39a2  screen-5.0.3.tar.gz
 # Locally calculated
 sha256  e79e9c8a0c85d735ff98185918ec94ed7d175efc377012787aebcf3b80f0d90b  COPYING
diff --git a/package/screen/screen.mk b/package/screen/screen.mk
index ed225d1983..c89d8b0a99 100644
--- a/package/screen/screen.mk
+++ b/package/screen/screen.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SCREEN_VERSION = 5.0.2
+SCREEN_VERSION = 5.0.3
 SCREEN_SITE = $(BR2_GNU_MIRROR)/screen
 SCREEN_LICENSE = GPL-3.0+
 SCREEN_LICENSE_FILES = COPYING
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
