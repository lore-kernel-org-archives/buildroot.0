Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD73606A680
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 09:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QtDK9wyA;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=igulP1yh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3B9BE6066C;
	Fri, 11 Dec 2026 09:58:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Klu8X2tsgXf1; Fri, 11 Dec 2026 09:58:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 46E5E60612
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796983135;
	b=ef+nDTqhFisCUMo2HCuH9pBhELoPx5g4cWk+DEOlwdBU8oCVw0JJd4zfFvXMIzjurgQT
	 sVSPfS136O4ljMqQ78R2bqeDRjaYOL51Nvr5bkNoLaEj4Sr3HVksJRKk8Xc6l41gqyPti
	 oUknwk3298xb6RuUa+x41Ba0SI3id6NkSPK0YwWaC592AbJr4Uq/+XVXIESWqsyqrMYtz
	 HpavFeR39+a+XSAVYlR8anp8i76R+XuDW0+IAt5CV1c20gX8AdPyzcEN4nDSlWFBwPpyC
	 fIb2bAB7xqM8spm1iY907nGQ5bG/FDgO9D13XkSLruuQaEqw1/pU+09FLi6WX4u6yPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796983135;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=9OSqdX5mh1U6z/2v+/JShgjSbdmFmf/xIf+RZllTLxU=;
	b=UplRQyJd2kboMdSGctkofW9SUfexiZb0CGB+Pc0i5w+E4haypO7KNCR4zGRfKo4TDEtZ
	 9VdGR7tuIETVpktnJA6HPY+vXpTrkbzqQlETySUPe8eOPfImCx/ALumiDhubOHKOe1p4J
	 LsLwsf26Ux4Ud28cF1SaPN71VP7UurUymeBMcbb4+xDAQlEk8Iw+mYUBcfpo1+I3/77I4
	 jmJG6OHqLBT0c+J41oLW6hsPPcQ+zXfac+/OLLejvsWAtfN0nIOqOBJxNcTeHJxBZz+Ht
	 GuMb8Gg4rsLdBkS8CMlgLhjxfWA/DDZBhKy+4P0Lrsy0/387wpoI7ewK8zbHiCEQS5Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796983135;
	bh=9OSqdX5mh1U6z/2v+/JShgjSbdmFmf/xIf+RZllTLxU=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=QtDK9wyAIlHOt2qs+wgqHEqumdp5SI4EPppZhyO/lBxWPP8wtgwV9XBNGDExAutDU
	 FV51w1kO+P2rJ8g/hhGDID9xeQ0LPLtK6U0/htJ/xIutE0qiQOym9ONmWA9ml3RZv8
	 XucmYELJe+kWEF+dE24CfnkmnhvmfbveOLUrXbx1pxB8lX5HsuF4C1MOEFmw0BvkCI
	 8h5KhzGLycPhqD/RBo3dLM53x+RBXFJQAUmFCWmoFTB2LdQeqiX7lL7Zn2ndInxtLk
	 96C0NWSTDZF1MxW6wN3GKyEadR0xz8IAMSZbhPFwE0wmbjWxLg2jlVI+e3UWBj1cb1
	 rOclqHGtV1k/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 46E5E60612;
	Fri, 11 Dec 2026 09:58:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A199B325
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:58:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9F91E80E0A
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:58:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QrZDPJkt76wf for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 09:58:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9F13680E2A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=igulP1yh
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9F13680E2A
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:58:48 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bxOox5ozDV5J9bxOoxeXWX; Fri, 11 Dec 2026 10:58:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796983126; bh=4+0Eu8G+r6JAavrO0DTH3JcqaeNEE8oUciGdhWC4dOI=;
 h=From:To:Subject:Date:MIME-Version;
 b=igulP1yhIsKSy4Cd+q0dPqe/vYNRBHyOqZe0XP7BIPmxZlsI2VFOf0yB+BHonSoQt
 KGIfDV2PWcukdv+Iz+aQ0Lzl3RIrGarBTRQMiJN+8pqgD8cgSoGIp3v/7VoSCJ+gYX
 s88lPU/kI0Z64a6jfvx+Y6SwxG+QgFzgxyILX4swV2zIKgst137uFVgNfOE7zAdsIz
 rUwO/0+kWCldnYiVyb9jtrM0s0DKBfVMl3RJSlx/fKbpxsmqxr4DyRARr2xTZSGnuw
 4XThZOt/PaqS4V//3+mpSgutIO03e94tSkBQ9m9JERwoST4qdpds8Xk8t9bxp+SJM6
 3DjPzuPHlVOOQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Fri, 11 Dec 2026 10:58:45 +0100
Message-ID: <20261211095845.1368242-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAE7wbUQvKfYYcTiI6lLqbDGuYt+4IbU1UkwBh+Fm83wSy1EadUZsM6ziIkETc1lEbnqXgXr1kYZY1saUme4qa8iPtx56vQGDhoj6J3MCbB60SPu1hIG
 S8UEnko05WpmwYeExDQa+vAKxBHs/Vo8QzCwFlbpsvfphnDyNNVsoMoewQ6S7Concz/kA9aNTaz++LtCwsLUPP8ca59SN0/R0EmT5Syi32/a/eL4CliLIZe3
 LB1bGUmSMjWmHHWxCWOaPjiTieOjBBjnn5uGIMqHElChYVKlQMBZ4A4jmWUeMzK1
Subject: [Buildroot] [PATCH] package/esp-hosted: bump to version 2026-12-09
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

This version adds a unified "hosted" transport driver, ESP32 boot and
OTA support, and reworks the SPI, SPI-HD, SDIO and USB transports.
The spi and sdio targets used by Buildroot are still available and
build the same esp32_spi and esp32_sdio modules.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/esp-hosted/esp-hosted.hash | 2 +-
 package/esp-hosted/esp-hosted.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/esp-hosted/esp-hosted.hash b/package/esp-hosted/esp-hosted.hash
index be7008c3f2..31b4e60729 100644
--- a/package/esp-hosted/esp-hosted.hash
+++ b/package/esp-hosted/esp-hosted.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  c964fb8c141ad746284c65808eebd25e37e7410b91bf0752bb7769217a865a26  ng-v48369ec75c9f6fdd8060b8f249705a4f19a5cb45.tar.gz
+sha256  ba7c72d9eb298fac1fbeff1d93816cce102c175078b0407ab29e9abde34462dd  ng-ve607bcc6930349843beb17856f5521c64055660c.tar.gz
 sha256  f6b78c087c3ebdf0f3c13415070dd480a3f35d8fc76f3d02180a407c1c812f79  host/LICENSE
diff --git a/package/esp-hosted/esp-hosted.mk b/package/esp-hosted/esp-hosted.mk
index 834cdb7902..41d53ffafb 100644
--- a/package/esp-hosted/esp-hosted.mk
+++ b/package/esp-hosted/esp-hosted.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-ESP_HOSTED_VERSION = 48369ec75c9f6fdd8060b8f249705a4f19a5cb45
+ESP_HOSTED_VERSION = e607bcc6930349843beb17856f5521c64055660c
 ESP_HOSTED_SITE = $(call github,espressif,esp-hosted-linux,$(ESP_HOSTED_VERSION))
 ESP_HOSTED_SOURCE = ng-v$(ESP_HOSTED_VERSION).tar.gz
 ESP_HOSTED_DEPENDENCIES = linux
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
