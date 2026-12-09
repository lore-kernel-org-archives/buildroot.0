Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8227D606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lGKEOxgU;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=lgjFOv4P
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5276261534;
	Wed,  9 Dec 2026 18:47:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W4W6_19R0o9c; Wed,  9 Dec 2026 18:47:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B521A615F4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796842051;
	b=ZIY3EEzg/26/i/28oFKRamRz6WI8xbNOM0UULroraRXWn7jlORF4rHElQ82U652vord0
	 RgOq9g99C3lNxqG7eJUOc5zzarMZDadkMKoCM0I804KrtQbS/L97yRAKM/HGT2dT7/oqB
	 6fEwDxk447cmAjHMb5DbL/KKOsfgYCuBkGlnkim24yBwlKd9B4IpO85zOL7P/79d4XXtU
	 orYHzmpYc8CSwgyxQorGe3hOp+Acs3scYk+xQQK54S2m7+U3oU4zwssOxa0D/ohQmRMk/
	 SPDOlbMFNc6T6mM32wuGgLbg9EDoYTVJonTQ+b4BUSzPaRvwY5flZ91EEMhvpv00p0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842051;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=z30ceItAILQV/qRyfBjowow6RzH1aBUeCkJBMR8tOg0=;
	b=B5AzRhVJQNJcbX4macbdl2yKKE7MHPzqZUdHUhXDKk9kLBe2NCx78wuJR11oTwi+pEUE
	 lMo0812zRQtwlh94fw5ae4vIC7BRdaNYMnUKlxRrPr2Kdk7aN5cZyszqajnssXOKf5hwd
	 yAz5soRLTORPloWmi58gRSbNCrBeb2u+mHMdUyjlDHiL0/YgeVKn5ijqwM9J0RUsO+SOf
	 CFdIpdDwDWkQtxjgEa3WbrcoKcLX+RilA8eUkHt6e0QEGNm78DYLtnbwHaXpQklqlKQO9
	 LwWINsVqQJU7B2HEREEopWXXY5shruTqbDPSCTWmtVQXFy1txpHGAdugCmYnOqS+4HA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796842051;
	bh=z30ceItAILQV/qRyfBjowow6RzH1aBUeCkJBMR8tOg0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lGKEOxgU8er1dAgBHkJcj0j+kQpWGvfz+E2Lr1XIRXMJXKS8AnhrHAGHupKksn3h5
	 Qz97H0zoH2TurQ7Dkxp0OcKmJgLBb6wlv4QBs1FdTDr9zpwC8z28lMz48NCDoPuL3K
	 3c7MG6nI466Y6F2WhxBrQkEVJ31sK3+QkCIChduy94cf27KaLEhWP6Uj/YVwmByfwm
	 FniVxGV7Y/F+h0SSlw815StwhFheLvUmevQELPTaadibSjcCgB9Eft8UG3bFuEa3+w
	 hbIpIxmHFuDgnbKvngA2GCS2hNHVGxC8NTkWPlmItU1B5B3SS0vw82ipg1YfPqXRx0
	 KNse2A0YsXSkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B521A615F4;
	Wed,  9 Dec 2026 18:47:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 945EB47A
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 79CB34070E
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DtNx-PdM2X26 for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:47:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1463240167
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=lgjFOv4P
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1463240167
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:25 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bMhHxZK5G2DgZbMhHx8Xge; Wed, 09 Dec 2026 19:47:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796842044; bh=mLbpQfB3C5fW2YvMUKX/Aq6d9zeTvbX4HlURP4sEUVY=;
 h=From:To:Subject:Date:MIME-Version;
 b=lgjFOv4PlN5M/ZBS2AXrbzGzU6xBaTjKqmrfKPpsD5AE59yPZelJlERtWpID+HHNG
 MTdHakIpYDEREn+wmQp1NmRtiVl2+jLAjUVxQ7XVsI0Vg7+VQNsHK/RjaUTflJqBfh
 01kOHrWnkbcy+WtT60s4oM9z5nDd2uagNEsVpBibtsx7PmcQdwYoc0C2kT6+U+/p18
 aRB2DmEWwuxB7zsULbgN09LFC4OjMeFPbiArBMzgjhSo18nFu+FMr7aHv6MASaeWjU
 kqgfiokzJhA/iYrAyiQOtMb1gmuD2b7keZuzc+6+arS6dJPHxCVpdTELZRGET9wuAm
 NBbLF+y53Kxhw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Wed,  9 Dec 2026 19:47:17 +0100
Message-ID: <20261209184723.15908-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209184723.15908-1-giulio.benetti@benettiengineering.com>
References: <20261209184723.15908-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFQPEbtloSC5SnFW1WVQOaZ3u1CC9TyQwrl7bzY31FZyPfzjtFPTzIS1j+RDChDGrw8ttudzlqS+eyzVIs6UpgtmEwO8efx82ql5YwcTwy1u4onSc8CO
 0g+8jT5X4xdpWq/5Jh3m8zNbWAtZkqpwLnoASAzCTzTv+cI75ozCfA0Nos5eEgSNy+JRc+eue4SNsm95M15A2y2/jVUW8Bdt9eNgTrEBW3FLTpZLipwCYeno
 H4hYvUSr3WgoDYLrX0duKAV99EkHwho2PRjXlD9yt/gPF+eH6+2H2qnY90cbV8nP
Subject: [Buildroot] [PATCH 2/5] package/dahdi-linux: make sure CRC_CCITT is
 enabled with Linux >= 6.15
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

dahdi needs the kernel CRC-CCITT library, so the package enables
CONFIG_CRC_CCITT in the kernel configuration. Since Linux 6.15 and
commit 7939da264bcc ("lib/crc: remove unnecessary prompt for
CONFIG_CRC_CCITT"), this option no longer has a prompt and can only
be enabled by an option that selects it. When nothing else selects
it, olddefconfig drops it and the modules fail to link:

ERROR: modpost: dahdi.ko: symbol 'crc_ccitt_table' undefined!

Also enable CONFIG_PPP_ASYNC, which selects CRC_CCITT. This has no
effect on the dahdi modules, as dahdi only uses kernel PPP when
CONFIG_DAHDI_PPP is defined in include/dahdi/dahdi_config.h, which it
is not.

Fixes:
https://autobuild.buildroot.org/results/d7c/d7c7d0a230553d9a1be420e1444738ca2ded31f0

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/dahdi-linux/dahdi-linux.mk | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/package/dahdi-linux/dahdi-linux.mk b/package/dahdi-linux/dahdi-linux.mk
index c688d3877c..9ededd437f 100644
--- a/package/dahdi-linux/dahdi-linux.mk
+++ b/package/dahdi-linux/dahdi-linux.mk
@@ -61,8 +61,13 @@ define DAHDI_LINUX_EXTRACT_FW
 endef
 DAHDI_LINUX_POST_EXTRACT_HOOKS += DAHDI_LINUX_EXTRACT_FW
 
+# Since Linux 6.15, CONFIG_CRC_CCITT has no prompt anymore, so it can
+# only be enabled by an option that selects it. PPP_ASYNC does, and
+# has no impact on dahdi as long as CONFIG_DAHDI_PPP is not defined.
 define DAHDI_LINUX_LINUX_CONFIG_FIXUPS
 	$(call KCONFIG_ENABLE_OPT,CONFIG_CRC_CCITT)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_PPP)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_PPP_ASYNC)
 endef
 
 # Need to pass the same options as for building the modules, because
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
