Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A30606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 19:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pN43we0V
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 55A1F405C8;
	Sun,  6 Dec 2026 19:01:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 93z9GAJQtfU6; Sun,  6 Dec 2026 19:01:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 716F2405DD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796583663;
	b=m0RJvcBq8el9O3bDnqZqci8cXtaUQfQnAmGUscuCifFyf1QHSX3RdqH02hyJtAN10On8
	 dfCPdzWW+M13EwNAUHSo091LGhk1rW7Qkr/ggvcWNCl0EzTK2O7hD3IXEkGWzAAUfKbA5
	 1XPaYYVzWgli8OuhZk+s2HEKvFmsBwOElVjbeH0OEy+1aphBflbblL2lPLEpF1ZB8krvd
	 RzK02GaQ5ZQ1/UZu4QeWyT55sZOuzv5CEGOuaeHnLwZeDLL8FHoyMz1yaIZX6pYfg7Snb
	 OydB995ItLhnsYtYHT4/sa099c1glXE58oRgSMXzGfCzN6uqCthSWXZnfJ7yR662U1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796583663;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ihb4xThv+Dp86vqh9cLQIes+sjTg+gpe/6w+pck8XA0=;
	b=klZY4XXR6FeBO892SKNqnklOB02pOz2ZjP4fDc5l1FU1NXj2wWVVpq2q8zLccvMr/qZd
	 eRE9p/r6gzJmqqheZ9CntswcO+Yxol/J/s0fD8z8t7E4uT67fBYBOjZ99uMov7GisfC/Y
	 YqAyZ2EMvlwh4Jzw7BqHFwLB6jDlW2E1DgnmGxro9a2Wzx6E8N/FXzuHncBtb7TKg4CTH
	 SznoW2eFb9P4tmZwPrnucaH0QZTJuHLkBw1lKPnkz9d6rXRl6lLfMJ+PcN2nn1lWdCNxg
	 nqsI4sSopIuWAeF0R21ieoqqdi8Kb43E5nhhXy2DSpvUwp4/L7GDrnmO+YVSkTPcDqw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796583663;
	bh=Ihb4xThv+Dp86vqh9cLQIes+sjTg+gpe/6w+pck8XA0=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=pN43we0VDOMsJELDltNOaCgZ0IT+/Jm1KNo5PJUn3uqpIXawiO/3T1flfU89fVX4l
	 Pa+qheobHiUr51XBoarLDqqIhZ0CBgk7L9xEpic+kotEEGWzdAD9d+2SRLxsFfvb5v
	 O4RdIh/xJjJyFsy6IIGdZynsESDB5PLkau5d3UUg1GStekT3U1dkweg+4ZGUza39T8
	 8DGOpjUx3lzE58pA8WBeP8hGXnn8JvfrTk8oSVJFCwH1dAAx1itK8ifspONEv5EBJV
	 DOZMrWLtF4zbxL0y2gxdcbkRQ4dFMGCNEy7XVW+C/L8lEVwcvScPVsT81uIbPWTC33
	 aOMvcDr+y6J8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 716F2405DD;
	Sun,  6 Dec 2026 19:01:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C8A1BE0
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 19:01:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AE29780FBA
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 19:01:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KGX5YKvpilCG for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 19:01:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C4B538108C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C4B538108C
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 19:00:59 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id C3A082C8238A;
 Sun, 06 Dec 2026 20:00:57 +0100 (CET)
To: buildroot@buildroot.org
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>, Marcus Hoffmann <bubu@bubu1.eu>
Date: Sun,  6 Dec 2026 19:55:30 +0100
Message-ID: <20261206190042.267471-2-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206190042.267471-1-buildroot@bubu1.eu>
References: <20261206190042.267471-1-buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/2] package/nethogs: switch to meson build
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

Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
v2:
  - drop backports that are now available in 0.9
  - reference newer autobuild failures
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
