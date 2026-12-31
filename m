Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A875606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 15:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fVQqJVLr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DCA6680863;
	Thu, 31 Dec 2026 15:00:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lIcDRDjvWSJP; Thu, 31 Dec 2026 15:00:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0D89780B9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798729235;
	b=CX4L+0NwlyO1wEWnBAknMdmyeZSeh18OIyYKT1DQSdp3jXXpVHFYbGK4pFzPMy1PhfiX
	 jLCtHYjg8viGVZNs9eciJO7u7Qo2dlVUyoFmNqQilk/TZqHAZcta6d3JmhRCW+ptEFZaP
	 HAvJL0XLzxSfTzLOPUP1uIhy8MwWTjY3m6zoQaoNIUq7stvpkO0f7YT/HF/My+W9nW/U0
	 ngLWrbN9LmhepnVkGwWETq2t79/zt/+kLBSS8tgObfC9RaLa2hK/vUbKvfWKNCzAW4rLc
	 XxOrzpPKNFoKxqMFIJgd8G9oMSfNuawPhBaFgZn5FKbunVpCX1LZ+3LJcoD0ecdMo0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798729235;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=fd39c9tGF5vmEnj2pFQCFfCfYUxVjWct3TIni2x10wQ=;
	b=iKRLm2Smcx23EKO/0GSiJZMNDvYFBlG5SgPwqXJrJty+g27zXeFdJlIjimjekJK8Hfc8
	 Huam8cL6Sj5d6IPP+uumP8a/VEdC+EbjgSTlhf9s7MNSmsDvkDgUGL9nRSMFpMQ98n8yV
	 Z+uSVQ1Px4nZrk1UgJJzWjGoHnOje3SvEiJsGJ6NlXSzDuAaBPYZEUkImxn7di2GBbYPk
	 qYfeS+zfUJsyS5lLxB9DaiGdk2UHjdz8xMh9MB3zrU+ETJbaZ3XP4ZdqS80Xo0bvzCL7/
	 itAvRyaMOR0zNSI4+aGPN0vxe/i8duovGWW7HMfAg0OTO0zaw/SBUEFrT23/9Y9VchQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798729235;
	bh=fd39c9tGF5vmEnj2pFQCFfCfYUxVjWct3TIni2x10wQ=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=fVQqJVLresXNW5DFixgyumM52cQbldJP6PHnS/K7A3RDe6+uPl29FsTdxD7+8I22Q
	 oRGWVTPid4l9CrtG/fwtBIaXNIFiyXtvDs9fE7fPPpLgoR/GC8RpAiJGcCTucgMLe9
	 BGOGKQ7icRgdEeZGqhZpkJZYpzF3sTSS2t8LVapcwtnE/iOgnpRg62+5XlzM1QGaJU
	 wS6JjRWetRg80EUSBkjyOr+ml5xtHiWfZGLr6kgIjHQ9uBQOBD7zUyl6oYe7Yrg0hl
	 7gB0JrIM4bQaAmUBnTMpnw5oUXBm1sQZ9EutLz3WyRL9v6/iyaKdtRW5u71u5Rs5uS
	 EP8+GkppZsUrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0D89780B9C;
	Thu, 31 Dec 2026 15:00:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1890C2F5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:00:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F26604062C
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:00:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Txxqb6OS3Rzp for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 15:00:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org ABD7340552
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id ABD7340552
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:00:30 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 495594E4036F
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:00:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 20CE660343
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:00:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 03B7D11550051; Thu, 31 Dec 2026 16:00:26 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 31 Dec 2026 16:00:21 +0100
Message-ID: <20261231150025.383082-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 1/3] Config.in: add support for host gcc 16.x
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 Config.in | 5 +++++
 Makefile  | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/Config.in b/Config.in
index 3dc93c2e5b..fcaa888b2a 100644
--- a/Config.in
+++ b/Config.in
@@ -94,6 +94,11 @@ config BR2_HOST_GCC_AT_LEAST_15
 	default y if BR2_HOST_GCC_VERSION = "15"
 	select BR2_HOST_GCC_AT_LEAST_14
 
+config BR2_HOST_GCC_AT_LEAST_16
+	bool
+	default y if BR2_HOST_GCC_VERSION = "16"
+	select BR2_HOST_GCC_AT_LEAST_15
+
 # When adding new entries above, be sure to update
 # the HOSTCC_MAX_VERSION variable in the Makefile.
 
diff --git a/Makefile b/Makefile
index 88e0f7c602..c21a82e5e7 100644
--- a/Makefile
+++ b/Makefile
@@ -361,7 +361,7 @@ export HOSTARCH := $(shell LC_ALL=C $(HOSTCC_NOCCACHE) -v 2>&1 | \
 
 # When adding a new host gcc version in Config.in,
 # update the HOSTCC_MAX_VERSION variable:
-HOSTCC_MAX_VERSION := 15
+HOSTCC_MAX_VERSION := 16
 
 HOSTCC_VERSION := $(shell V=$$($(HOSTCC_NOCCACHE) --version | \
 	sed -n -r 's/^.* ([0-9]*)\.([0-9]*)\.([0-9]*)[ ]*.*/\1 \2/p'); \
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
