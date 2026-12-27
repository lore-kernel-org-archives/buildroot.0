Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10622606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 23:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WQ1RDxC4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B66D440563;
	Sun, 27 Dec 2026 23:47:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VFMoPptTHYTG; Sun, 27 Dec 2026 23:47:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DCF8540568
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798415254;
	b=RQ2Jl6PkYgXYqechZxSP1YeDV8T2n3nQ1WQmPGRb6FvxdVzKi+Vkaufcl9Rv4QDZ4Wof
	 9PBE2b4rk04fKgpw8L9eJExh7XIzFF15z6UcosGbK+CnT9KrrzVL7lq2bcx544nu50KR6
	 wVkMSMJCMJxUzzfM5t1+J94KPH0vPLf6R4vSxZlFraZtwaSL9HN+EpuKaiXhBwAIiod4e
	 gllxxXK9bC0aqvGGS30vnpLiPqt8Y3bRAa3KXRq05K/r//Xw4rISh0IDXoasIPotCkIKV
	 ZrEFD0CTHRrGGCGQK6zkaah/AqO1vYnYX5Dus8aSCpUlmE2qRSIl86X6HW5Kr5oCMMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798415254;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=e4871Um/EcRcheTRkzTGFYU/lXZJnwQJ9bJ0aODkOhU=;
	b=EbfV/YdjuWeJ/dnxwkiMIyL9tMpzjivCCaVyaeMJiSQ8+4Upj7nB3VKXsmpB+bWF3POR
	 MxU2Z470//c/ffKZQdTYTu7EWNEuWEWvzezU5M3i4TqTPs8oTBzomsMK9bre3xTjes3B6
	 LHNNPTyD2cg+31XV+5ooy81xusmbAraLLvYDJdLRePyoxCZewe5E8KGElRhX5YoGGvwLp
	 xtB0LDguLdeXnyqtKWJrCh5EMv52lDeY6nMWPCUAErNs2cuc2KDXT+mR7wPWMLZsj2Hfc
	 BcSNhCa9k9gnvRJT/muJiVt1iNqPu7r/J/XiG/726naDBnYNoojczOu5EYBjhw4Y5XA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798415254;
	bh=e4871Um/EcRcheTRkzTGFYU/lXZJnwQJ9bJ0aODkOhU=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WQ1RDxC4Llj2+ebOyGmztf7nnCQS92b1gaOQjAgZ73uUUOby1b7hA04mQTUuS7wUP
	 /Cfl86H5WoA3vThu3doAwDk1DbCWMMFWAq1UzVf2jg+B32xCuzaVaFjpRdxdXO9mTf
	 66qPRpRKso0uNX/rXW5iTghiTLyhTbXgBHQac69X9HSDLUvJpduRxebFJbCLI1qEhH
	 i3V0jgLhLDwjMww534h4NN1kd4ZIqr2ULuU6I71h/yx9xzq2mweG7xFTJiWA5inpfj
	 MXVJQswUCVEDnRcAdQQPTxPBEh8rb2kTezgks780p505691ZjHgIDiPaZWcDATLOOR
	 tq/yYEtTRh2tg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DCF8540568;
	Sun, 27 Dec 2026 23:47:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9199BA0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:47:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7758040568
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:47:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3uSQES2gEF73 for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 23:47:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8BF9C40563
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8BF9C40563
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:47:29 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 397ED2C84E3D;
 Mon, 28 Dec 2026 00:47:28 +0100 (CET)
To: buildroot@buildroot.org
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>, Marcus Hoffmann <bubu@bubu1.eu>
Date: Mon, 28 Dec 2026 00:47:18 +0100
Message-ID: <20261227234720.749109-2-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227234720.749109-1-buildroot@bubu1.eu>
References: <20261227234720.749109-1-buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/nethogs: switch to meson build
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the meson build system instead of the hand-written makefiles.

Disable building and installing libnethogs, as it has no consumer in
Buildroot and was not installed previously either.

This fixes linker errrors in static builds when libnl is also built
(which is a dependency of libpcap but the linking flags from pkgconfig
are not picked up in the handwritten makefiles).

Fixes:
 - https://autobuild.buildroot.net/results/754/754e5f31c220d69f3bf2e9f67f4ba081fda1533b/
 - https://autobuild.buildroot.net/results/d1e/d1ee749e13dd21191a5a1db52c28a668d80cc8bf/

Fixes: 9ef47358431814d752f1005f99415f3f3e205fe6 ("package/nethogs: new package")
Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 package/nethogs/nethogs.mk | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/package/nethogs/nethogs.mk b/package/nethogs/nethogs.mk
index 965573c83b..02828ea55c 100644
--- a/package/nethogs/nethogs.mk
+++ b/package/nethogs/nethogs.mk
@@ -9,13 +9,6 @@ NETHOGS_SITE = $(call github,raboof,nethogs,v$(NETHOGS_VERSION))
 NETHOGS_LICENSE = GPL-2.0+
 NETHOGS_LICENSE_FILES = COPYING
 NETHOGS_DEPENDENCIES = libpcap ncurses
+NETHOGS_CONF_OPTS = -Denable-libnethogs=disabled
 
-define NETHOGS_BUILD_CMDS
-	$(MAKE) $(TARGET_CONFIGURE_OPTS) -C $(@D) nethogs
-endef
-
-define NETHOGS_INSTALL_TARGET_CMDS
-	$(INSTALL) -D -m 0755 $(@D)/src/nethogs $(TARGET_DIR)/usr/sbin/nethogs
-endef
-
-$(eval $(generic-package))
+$(eval $(meson-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
