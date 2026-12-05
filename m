Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25EF606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 18:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sRbiWp/G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IVuMezK+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC7DB407D8;
	Sat,  5 Dec 2026 18:02:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xNGNF7Vp5093; Sat,  5 Dec 2026 18:02:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5AD4440881
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796493775;
	b=hjqvWdUgzSOJdOlYFF/60wjsVHBsv7PglVa2ZuOivqUWG4mlBXJcX3ebcxNWqNrFy2L9
	 /+VLdGa0yzSxU+7DHwmA22Uz5nQ5EH1vePoaYGdAehLVXuTV2KZeHKIo4OLI28Ner7yDB
	 3NThpO7hGApgA4zaR6Uqv1TXt0hgjXXYHO81a3pKXQU2vpiQ7xeMeNJse0ORPy8+BRZsn
	 BkXwJoBo0yfMDDhvG7xGLUAKN9/v+CH4OARFwuK2dgTZqqldVeNd+/LXNaGwmZZfbH7UK
	 8xkKZdscdbUXT9efTGOt4Lyz/yE+pARkpXfVeUO3qjYeqQgWhVxROovJ/hb1sjjw/FQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796493775;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=uZG/azmN707Z2MMsPaUNZKdSfkTOPwBRMoIo6Ezzrj0=;
	b=E/3sI/vb8TNeRRV4P20XuD2NixAQJIPLYfGciqEF6vCBw78DjaKMuXobVT5Ci03NSIOr
	 SsaAOMW46B0aNGZFR1oCQzHyuuOaudDOwiKI9lc3onrD6GdwaW0EwfRv8/ehlhe2AHb/n
	 XHZ0ixxVVaVl1JyApzRj0eBD+LClISQtBqB7ih3NTD+LydMg8RMW0wTy/l5WQQCn5uFCT
	 11hGFqQTPONpImnFDoROORFD49soc54Kxft1OZQVGL4mPKXajnCwUBqJFeukZJj7XRpb9
	 Uvz/8eCSuK8KDwCBDQNVVDGeVuLcB4ZbRNmX4H6TrMW7sI9/b8dy+vGpN8X3kFsLGsw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796493775;
	bh=uZG/azmN707Z2MMsPaUNZKdSfkTOPwBRMoIo6Ezzrj0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sRbiWp/GPz5TxIVaqGR8gotPMs2xcFdjd68oIXyoQH8n+CJrIF9/mizBbYBsvKG4X
	 sYn5cgDrDTQg03iv29CuCE5E/lE/UgkTeQrDgLtxZR18t6QM0ZdTpeFjLrm0Bp/urw
	 esI2U9as5/04j19oZ53WKrgNBBMFTPjVBod7HqIQsPFIV9sfHIonUMXLAZWp920o7d
	 CrqyJFWG5+l8Ub9W0KCCJY3bbxqnZ0+v7AbRZ8766rB/rCP0TMW5vg2n9lfaf4tnhV
	 8F8FaFCMuqYNW5ZGojl+yjltzF9JxfQvObR1oAMZG7jj8c8AduOjEJi9PwRyob8NZ4
	 6XODFYQXxKCuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5AD4440881;
	Sat,  5 Dec 2026 18:02:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 763E52C7
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6439581BB4
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UIt0TqBncmi8 for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 18:02:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E887E8122D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.42
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.42;
 helo=smtpcmd0642.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=IVuMezK+
Received: from smtpcmd0642.aruba.it (smtpcmd0642.aruba.it [62.149.156.42])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E887E8122D
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:51 +0000 (UTC)
Received: from localhost.localdomain ([87.20.76.210])
 by Aruba SMTP with ESMTPSA
 id Zu5vxP1XJNNN9Zu5wxnSNy; Sat, 05 Dec 2026 19:02:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796493768; bh=yQKAqE4IhdYOySC0kVETvll9/JLmx8dw2C1fHx0Za+E=;
 h=From:To:Subject:Date:MIME-Version;
 b=IVuMezK+9MkMufEsvda9vG3kc5bJpx1bLwRvv6eo5sscugRpMOQeloVvOLpuKMgTE
 KqF2c08Y7IHtXEyYSD+JbxG16WM+Kn+6MOdaSfmsGl7xR+GSLtyhcuyBNgI/BhUC5n
 a7M6HyclJCzhFis7ewdT0qLwRhqydHDwPW1zrREZwOKwk9BlWPeALtyGZ3lBFOd/aW
 N0ZaXblVBDbxIrUXInW6OhBEJv2ptJbfsNheAEtICX2wQi3nR0rW0zb+4FQpa5YKK0
 zBul33G+YTsl+mqg9hTh0K1LFiglDK37P2SiYOxdpK4KK7dpMvr0jbfGE+it4D0wa5
 40youtiv5lwLA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Eugene Tarassov <eugene@largest.net>, Norbert Lange <nolange79@gmail.com>
Date: Sat,  5 Dec 2026 19:02:37 +0100
Message-ID: <20261205180247.13158-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLfWSPR8kmG7oEkJ1H79XmQU0jIxjej/APjFFzFV/XntrXzRDzNkKu2V7gx9IM6FaFZ7kN/lIte7YkFIuf064gVmuwGRnTPZAz4bB7OptDiJTapXjxot
 mYLl916SuD6d5gVzm38fFqckTTYHJLv+5CfySq6FGDuewMLAP/Ur1uCLe1a7K266OfAN5xbOPf3lcRbaCzF4Poz8gxlPFSnAa1eXNkJ+D8CrFzSNLyn2ks8q
 UjVoKC/2K//VvkUIVP4swKfDUXSGfUKotafBS5qnZjPWDXDoqmdT0bmNHDOKB6zEOJxsKbq5OyVCvgAffhI2xRMvJM+i0Sze1j7Zwr9zKWQ=
Subject: [Buildroot] [PATCH 2/9] package/tcf-agent: fix build with CMake 4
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

tcf-agent requires CMake 3.1 as minimum version, and CMake 4 dropped
compatibility with CMake < 3.5:

CMake Error at CMakeLists.txt:3 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

Pass -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to fix the build failure.

Fixes:
https://autobuild.buildroot.org/results/944/94477eedf25e451dfd533e2ad2693cf043a55f7f/

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/tcf-agent/tcf-agent.mk | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/tcf-agent/tcf-agent.mk b/package/tcf-agent/tcf-agent.mk
index e90334c783..9dbdee4788 100644
--- a/package/tcf-agent/tcf-agent.mk
+++ b/package/tcf-agent/tcf-agent.mk
@@ -18,6 +18,7 @@ TCF_AGENT_SUBDIR = agent
 # it will not be used (unmodified) outside the tcf-agent application
 TCF_AGENT_CONF_OPTS = \
 	-DBUILD_SHARED_LIBS=OFF \
+	-DCMAKE_POLICY_VERSION_MINIMUM=3.5 \
 	-DTCF_MACHINE=$(call qstrip,$(BR2_PACKAGE_TCF_AGENT_ARCH))
 
 # tcf-agent uses some arm instructions in case getauxval is not available.
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
