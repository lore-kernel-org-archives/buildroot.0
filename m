Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C97606A323
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i/avv25I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Y6So3YYz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0157F6FBF7;
	Wed,  9 Dec 2026 18:48:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s2VWQlS0_gyJ; Wed,  9 Dec 2026 18:48:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0FC746FA2D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796842061;
	b=djSBqADLuOnhoK3JEUprSJ2WxrcYwnHwx8+V1mJ+jVkxcaj2KTD57wvejS7jWKC9BEJo
	 WvzYfOffuTZ1zD61PgnLuYdKup9ryd8/bvTI96tq9VyXQGVU6yjqql20WpEjbhCCyJiTN
	 V+Nfj3xqhXZ38+2bXcMnDfUr99JPcPUvC5VdSuM8Idt/dqKeVfC00xoA/WvwbJiPwz9Nn
	 Dx6x3aACU6bIVUU21rmoneX+13IkfjUbw8TrClwPjvM/J5sl0oWCFafBYm0rWZnX7M6jp
	 +P7tpAQ/mNvVxSxG1ukXXorb5S+mH84+SvXdjyWxXIYOib0r8p3u+VpgDrjeF+6jeLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842061;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=8Igqw18WTlnAv2KnIEh/OMNitrhXCP4+uLmM+DgbGwc=;
	b=J90S2ACHtoarI5LzNSkZx/7c52cMQwwqarVRRa0H6LWjRA0V/T7N8bQklNbnoapitzLB
	 SvDxqfjKZlZVpcHBcUvmaTrYz5LNL7a2Fls16LFjn/wjIy03oaDY5ZwljyLVI031dIOUf
	 FBah4HTlPTKJ1IhrT4vujpmaXcqyddtjXSJ2ke8YXD1mnEJ8EaiS5Cbm1J/hl3zYppU+3
	 jFrJ/1jZ9Xl36umElIEn4hdXirFvtzAjuRCMY43JKXZc6EJZ+sJHAmR/vqE+WSi1arCug
	 nAzirnyWcY6ese8mTo5+BlH3xcv3DXY2l1F6cpTv7N9V4MUI9r2ONkKvdHJQqSJJqAA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796842061;
	bh=8Igqw18WTlnAv2KnIEh/OMNitrhXCP4+uLmM+DgbGwc=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=i/avv25ISQswj7lT3EJ9sGwcMDr6qUoUjxHRAJ3PI7bcZ+d1zWL9blNcmi+GkH5mP
	 6XvvBkPpZNNMyIDQRgY/zNb5QFmhgbOxgnpy8pu6H7utBPX6yvnBr1trGpZtOwUq2H
	 Zq7GzWpnEbDkif7NmI8+YMJUrigD2E3lWYS12DaOXXKekj1YbstNqdzNwrN3y8FaOS
	 7erumJYkzIYpJbQX1khzqgCtvJdL8bax2AXgJbM4azAH1iDjoHXLiXVJQSKvznGNoa
	 vxAMrTYwL7KkwV5NzoXWpb0RsCerXWgCVOJVb3j22J4p76F2DEJCRNRoFERZ/KHrog
	 QRAFrP6KZ7MkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0FC746FA2D;
	Wed,  9 Dec 2026 18:47:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6199B1BF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 46A6B40638
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2MVoDvyFt2Us for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:47:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3B3FE40167
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Y6So3YYz
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3B3FE40167
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:31 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bMhOxZK9K2DgZbMhOx8Xht; Wed, 09 Dec 2026 19:47:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796842050; bh=lD3spIP7TR7jGczBSAIiSr1ZCG2IPypnzYTEjJYOU7s=;
 h=From:To:Subject:Date:MIME-Version;
 b=Y6So3YYzn/Pwp5yNXrdPskfkvxor/FkT+af0jKIin1OHY1SZttKhr3YYbEaip8vb2
 5kSp1Loxw5nJqBBLAFFrhwjmo3jJp33pWRiMFrV0SDIBVLedyDjlJlZPHTYvfKdZBa
 fzO32mpEBQGl3tQinzUZhkJyJdmIWjgJF/jrDjTljrXkGq0NWs35hw+Rz2SRmbYgn3
 Zhdgt3Mva0TLxvinUBaN+dvsPZ5SdwpQ/4I+xhzZ3GaiwJk5YXsJcAiC1kNymoiIYg
 FGfZgWJWXdg7l1KkbXJCH5LfyWh16y91OJeWHfUY9NwCQ265NVdioNLpwCDrRwvOek
 XxMfISHwP19dA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Lucas De Marchi <lucas.de.marchi@gmail.com>
Date: Wed,  9 Dec 2026 19:47:29 +0100
Message-ID: <20261209184730.16198-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIsqueStcnNBzzF3lwxEyBKO75Y2mEonxpS+Rt+M+4JNHt5XHpWftYklgBKhkAonIB072Av1qv8l8gI5K5ONnLdZGYLcTokv/wOwNAlz7gf6xfCyurjN
 7pydxHat9zhukQJ44L0htjI1B5VOCjw6kAPku7M4ewai3gBa/cBQsioJBKzx32EQSwqxHM+2PDLc7bpl5sRC4+bI+KSkDgeiGgFtKc9kEL61c8KGPzp6PO0A
 Lepz9Sv0e0KekwKXmG+M0pn58nmH1pMloSTx7xlmB909efq9stItQ8FQcsYZs64qPUMHBtjTbjuwvqrMMWe4cA==
Subject: [Buildroot] [PATCH] package/fswebcam: switch to Codeberg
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GitHub repository has been archived and its tags have been
removed, so downloading the 20200725 archive now fails with a 404.
Upstream moved to Codeberg [0], so switch to it. Fetch the release
tag with git, like the other packages hosted on Codeberg, and update
the hash accordingly. The content of the archive is unchanged.

There is no newer release than 20200725.

Fixes:
https://autobuild.buildroot.org/results/f91/f91d6d77e4749963366d8b0a6bd57655c3175b12

[0]: https://github.com/fsphil/fswebcam/blob/main/README.md

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/fswebcam/fswebcam.hash | 2 +-
 package/fswebcam/fswebcam.mk   | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/package/fswebcam/fswebcam.hash b/package/fswebcam/fswebcam.hash
index 6ecb0d9794..f5b48bc547 100644
--- a/package/fswebcam/fswebcam.hash
+++ b/package/fswebcam/fswebcam.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  d5439b2bf49bb634100d7e42ed9854f84bfd355c1d40bc3d4d81593eeadd8aee  fswebcam-20200725.tar.gz
+sha256  ef2bc5e44ec115b1efc97eadf8a55845c69688f6b3a3fb3799f65b570f8cc697  fswebcam-20200725-git4.tar.gz
 sha256  204d8eff92f95aac4df6c8122bc1505f468f3a901e5a4cc08940e0ede1938994  LICENSE
diff --git a/package/fswebcam/fswebcam.mk b/package/fswebcam/fswebcam.mk
index 12e7860e7b..81f11c3930 100644
--- a/package/fswebcam/fswebcam.mk
+++ b/package/fswebcam/fswebcam.mk
@@ -5,7 +5,8 @@
 ################################################################################
 
 FSWEBCAM_VERSION = 20200725
-FSWEBCAM_SITE = $(call github,fsphil,fswebcam,$(FSWEBCAM_VERSION))
+FSWEBCAM_SITE = https://codeberg.org/fsphil/fswebcam.git
+FSWEBCAM_SITE_METHOD = git
 FSWEBCAM_LICENSE = GPL-2.0
 FSWEBCAM_LICENSE_FILES = LICENSE
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
