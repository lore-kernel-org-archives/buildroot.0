Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198D3606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 09:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TJGdogz3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E42518103B;
	Tue,  1 Dec 2026 09:02:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 62LgSzKrtxlg; Tue,  1 Dec 2026 09:02:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EA2E68100C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796115728;
	b=DTLBWZvO3F+dkOV9nVjzHKBSS5wrULXhQjsqFjyr65NNKxQxgE3L/mjPCDnQZeIlaQKk
	 j8pJ/e2bImvnWtfCU75QOYvpXYXWMA6C9chMJvT8sbeJuEZ3q/y+noqr5ZAWW+6y3ns0F
	 HWOL1ZH65N0yddPQGmZrkoFFPvbPCp6H3vhNwj71UDitE11jbRjo6pVqI9dkjJaeTMs+c
	 c23KQ8v3Hdjz2G6tTH9nRDONj2gP92Ja+bdEfth52AoS9Hqm4CJMZsCbeWQOo9bKotdH6
	 I2Y2HXOlEwEE6i4+CA2MgL7xTODXCyK1fdBVpne13Y52TkRlqGAdSjri5SmEQ3ryTuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796115728;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-Amp-Result:X-Amp-File-Uploaded:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:Received:To:Cc:
	 Date:Message-ID:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=GhHuSnbcls9mUAfsjDsMOil9QmoQC1El06YbVIVlN+0=;
	b=r/YLm1J9BbFCmioKOYfajPHeQ1bPx7zpJKtMKWumLVR6jAAB28coam1spxz2yRz02hIQ
	 oV0QNZ7a4tVG21LulyR+Zgos37zA8JJddip+6Gxd4O7b9bbesT5lkPGf9RCgZPJCVU6Tr
	 H10e19qRXnvvrxFDtyImVJw6J2ogFFTSfca04W9IOriP/Ew9IkFhcD2GN30HzDxOTskCB
	 38Xw7O6lUD0yhk9dz9bgV5J9BSIPlpLYvf78Okc6a2N2+N6Dzg4Htk/CGrPJ2qZ2++Hpl
	 QLl5lBd5Tc85Y4hMzAoRFyCIsq2mUtemFnh2vg4KgjATvascaqrY0q6ATn2+7cIfQBw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796115728;
	bh=GhHuSnbcls9mUAfsjDsMOil9QmoQC1El06YbVIVlN+0=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=TJGdogz3JhI1R9wKQDZp+CoKTHV+Hlp9vo+kFjrQhiV6HhnHeB5hmjNmAylEdHlCm
	 ZeEDfyPlunJ+VlsEYVpESUMkPIAQYABxHtZ1LiqAClQ4nta0kVFgzkwkaxDx6PoOD/
	 SClwSAE1gAKI5JiRxReMfA6cHU8IyjyzrkMdL6l61z9zNndyaTmrOxHetv+22NjPhd
	 4Ry+S4c+ibuzvNeYRdDLkCio3RN0MYHbMwrvR3TxIiapqWZsoFQQh/ubkhADvFa/2C
	 6iIFH0SEd4orBwlJavd62KAqCI81NXhPsHVLyUN+Rd4dnk7+iO/fRWe5G1P/Jt13np
	 gLtIKoKOEjmBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EA2E68100C;
	Tue,  1 Dec 2026 09:02:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 878C53C0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 09:02:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7981B8102A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 09:02:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jH0s1nMRiHYn for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 09:02:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4CF9D81027
X-Greylist: delayed 63 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 01 Dec 2026 09:02:03 UTC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=23.90.104.144;
 helo=esa1.hc555-34.eu.iphmx.com; envelope-from=lukasz.tekieli@mobileye.com;
 receiver=<UNKNOWN> 
Received: from esa1.hc555-34.eu.iphmx.com (esa1.hc555-34.eu.iphmx.com
 [23.90.104.144])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4CF9D81027
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 09:02:02 +0000 (UTC)
X-CSE-ConnectionGUID: FFpFgasbQFaIPkPFJ9Kl9g==
X-CSE-MsgGUID: ZkQoBvwoTdKPNsl/pMTnfw==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces04_data.me-crop.lan) ([146.255.191.134])
 by esa1.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:00:56 +0200
X-CSE-ConnectionGUID: t+nImGN+RLW8rzB1i/8UeQ==
X-CSE-MsgGUID: 3kH1UzDeQ4m2W1y+t5WsOw==
Received: from unknown (HELO epgd056.me-corp.lan) ([10.154.54.2])
 by ces04_data.me-crop.lan with SMTP; 01 Dec 2026 11:09:25 +0200
Received: by epgd056.me-corp.lan (sSMTP sendmail emulation);
 Tue, 01 Dec 2026 11:00:55 +0200
To: buildroot@buildroot.org
Cc: Lukasz Tekieli <lukasz.tekieli@mobileye.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Tue,  1 Dec 2026 11:00:49 +0200
Message-ID: <20261201090053.2284997-1-lukasz.tekieli@mobileye.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] toolchain: propagate external sysroot copy
 failures
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Lukasz Tekieli via buildroot <buildroot@buildroot.org>
Reply-To: Lukasz Tekieli <lukasz.tekieli@mobileye.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

copy_toolchain_sysroot continues after rsync fails. A later successful
command can mask the error, leaving the build with a partial sysroot.

Exit with the rsync status if either copy fails.

Signed-off-by: Lukasz Tekieli <lukasz.tekieli@mobileye.com>
---
 toolchain/helpers.mk | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/toolchain/helpers.mk b/toolchain/helpers.mk
index 21c710d0fb..62d80fab8d 100644
--- a/toolchain/helpers.mk
+++ b/toolchain/helpers.mk
@@ -120,10 +120,10 @@ copy_toolchain_sysroot = \
 		if [ "$$i" = "usr" ]; then \
 			rsync -au --chmod=u=rwX,go=rX --exclude 'locale/' \
 				--include '/libexec*/' --exclude '/lib*/' --exclude '/sbin' \
-				$${ARCH_SYSROOT_DIR}/$$i/ $(STAGING_DIR)/$$i/ ; \
+				$${ARCH_SYSROOT_DIR}/$$i/ $(STAGING_DIR)/$$i/ || exit $$? ; \
 		else \
 			rsync -au --chmod=u=rwX,go=rX --exclude 'locale/' \
-				$${ARCH_SYSROOT_DIR}/$$i/ $(STAGING_DIR)/$$i/ ; \
+				$${ARCH_SYSROOT_DIR}/$$i/ $(STAGING_DIR)/$$i/ || exit $$? ; \
 		fi ; \
 	done ; \
 	for link in $$(find $(STAGING_DIR) -type l); do \
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
