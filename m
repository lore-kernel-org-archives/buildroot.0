Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D76606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 18:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jLvsO0ud;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=O61QeF2E
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE78340A3C;
	Sat,  5 Dec 2026 18:03:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4zGXlnOCzSh3; Sat,  5 Dec 2026 18:03:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CC8E240A07
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796493790;
	b=kJn0IPfz2s+jl4wbf2Xz75FgBaATv0ML1fUFKY4vMRDBSG4/IU1Kz5f1Opqhj3+Q6gqG
	 zUJdBlAOI3IwJ2JPi1mm45L7ZVxZKGrSNf3X5daIMc0sIRaYBPo5atw5rym1ec2tPnCMU
	 tVNcs/fSJk+uh9kPUqLSieaZEl6RjHlN/ITEtB7v1ILwsGRbB8uVbSqmNYOgP52R94+0W
	 wstmWu4sdwZupnJA0iqXXEypCNAyGbaNPU8cuU0//UyaMODUw/E4hARh3LVoW9z6pmc9A
	 U6N6cQeMJ7Ye5ZOIl9ty6RGSolY+ZcFrADNieDK53umybQxaPUej16Afdv8YxVnrzPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796493790;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=q/yG8rRH3huKwHJN6pDlD5NvA8NnFCSfv9aCKaMAOO0=;
	b=iEMUAGvuHE7/Q8vhMVBQCKxWzRcDkKX1sZxQfinx08EVpZX0b9fBXnN2M5oS2ZqukdvZ
	 341yaesm5Ldv7uMOF6Rv0nrCpeN3JslDYHfha0Paj+5/q18GrktdNqvu66K7NwITBF/BF
	 nZrWo2hYfq/NMKPT0SyAwe1+Ez62s+5zeeAmt69KN9wHtcZkgH+zUWBgubALJThzC+feJ
	 ZGBHv1YtarXKEgyf6+MVzFfOV2kVVUkUG/RmM6o16aCKyRaEPao1xPEHSXR+lcIJvfN8m
	 8NeY3EkjK95YC03krhEEQwO+FU2ee1OcH9FmRhxX3jRNM7UF3axCsZPkWC5wXshAESQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796493789;
	bh=q/yG8rRH3huKwHJN6pDlD5NvA8NnFCSfv9aCKaMAOO0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jLvsO0udT7fR7RWIjfdjYJyo6EC7uNhWwqWn/CF8dpF6Lc/NlCtitHhFBEk/lGUzk
	 FklPM6uviPQ0F1sXsnQfiFhrGSfKxQUhMyXFvQuuF3FPfx534SQEpEIhKl2uuRHo4o
	 SOnP/zkMrueXX27nbINpMbEiEyJ5E1eHy1/fqIuyGA+V8Z5QHEZmP8cwmei0ixlvaH
	 fq91Rl6jKuFpSxcp1Ox1hiNzLQ4IDKsKRJcNXhnpE6SYa1kRk/HufnV8voL6Tyyynl
	 Pl3WYXqV7YqVJzYkajXHkF6A1YsbRwjbHQQL48i0ODYgXlLQh44Cieo/9C8SQqsUKV
	 oKrZZinZWUytg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC8E240A07;
	Sat,  5 Dec 2026 18:03:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 503CBA35
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 345578122D
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MDXXKk2mWy7l for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0949281747
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.42
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.42;
 helo=smtpcmd0642.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=O61QeF2E
Received: from smtpcmd0642.aruba.it (smtpcmd0642.aruba.it [62.149.156.42])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0949281747
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:51 +0000 (UTC)
Received: from localhost.localdomain ([87.20.76.210])
 by Aruba SMTP with ESMTPSA
 id Zu5vxP1XJNNN9Zu5xxnSOD; Sat, 05 Dec 2026 19:02:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796493770; bh=YNwFr1pQxNfIiwLcfOUub7jGsDJoSuy0hQXJsyJOwsQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=O61QeF2EHLeDTOj+dK02nLArdJ2FoAlPSD5aZIREVx3ayfBA7XHM6IbZZJuJS75Ln
 6S6ios5xf8FNSYZ4aGA5qEcXHlhQqx2AYr+Dn/k2tyZ28msGkEih3e6veItX/l59zg
 o33mIvTCoV8L24RKF5znDEfGOh9tSSGuaPjHyrlAP5S4EgYYSD69gmuzUAYktNQM7h
 2RM3IUZX0kZPeo+T26clNlZVecXB/FIYK0FMd8HXaGwDlQjw5niACD6+w9MUFALojj
 ICYUYlGwc6gfrUoUreL3IynW0y2F2oNNLjwbkpcdE0XYXGXnRJCtR2CuU95fvJwtFE
 NUYBSQZrneV+g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 James Hilliard <james.hilliard1@gmail.com>
Date: Sat,  5 Dec 2026 19:02:40 +0100
Message-ID: <20261205180247.13158-5-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNK0LgPdNjgrsruvLFBUV3CPROAvnh6xs4DRZQzUDEHt2yQ0V9cow58rvreBPcL98VfG0VPwcyaVzfzSyPBYXDumTKNum6vIZRPw9iwJgVG/FW8MXhLE
 oCMZlIsaI7o+um6PdeKoS+er2AvRLvzvk8Hf3l3PSP0bOSqBG6W3JzLpJSJhrw2ptZWiTaijQBKzXNkAAsl8CtgqGYo/wmL8odngoM+FGuB6+CKZJkSZXdr1
 mJw/z5jTHvgjZyeNnSIEoglY1Sg/Y9m9SSvGjoyR06Gm2zYSuUlgh/w6UpR1VU3BuwP6UUU1WT1AQOh3wmVeZw==
Subject: [Buildroot] [PATCH 5/9] package/superiotool: fix static build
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

superiotool links with -lpci only, so on static builds the libraries
libpci.a depends on, like zlib, are missing:

names-parse.c:(.text+0x1d): undefined reference to `gzopen64'

Retrieve the libraries to link with from pkg-config, which also returns
the private libraries of libpci on static builds.

Fixes:
https://autobuild.buildroot.org/results/cfa/cfa6bd8f81fc76bf7777dc861e94f20dcbffe2e5/

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/superiotool/superiotool.mk | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/package/superiotool/superiotool.mk b/package/superiotool/superiotool.mk
index a73be1d6e7..cbc1b59e1b 100644
--- a/package/superiotool/superiotool.mk
+++ b/package/superiotool/superiotool.mk
@@ -10,7 +10,7 @@ SUPERIOTOOL_SITE = https://coreboot.org/releases
 SUPERIOTOOL_SUBDIR = util/superiotool
 SUPERIOTOOL_LICENSE = GPL-2.0+
 SUPERIOTOOL_LICENSE_FILES = util/superiotool/COPYING
-SUPERIOTOOL_DEPENDENCIES = pciutils
+SUPERIOTOOL_DEPENDENCIES = host-pkgconf pciutils
 
 SUPERIOTOOL_CFLAGS = \
 	$(TARGET_CFLAGS) \
@@ -20,7 +20,8 @@ SUPERIOTOOL_CFLAGS = \
 
 SUPERIOTOOL_CONFIGURE_OPTS = \
 	$(TARGET_CONFIGURE_OPTS) \
-	CFLAGS="$(SUPERIOTOOL_CFLAGS)"
+	CFLAGS="$(SUPERIOTOOL_CFLAGS)" \
+	LIBS="`$(PKG_CONFIG_HOST_BINARY) --libs libpci`"
 
 define SUPERIOTOOL_BUILD_CMDS
 	$(TARGET_MAKE_ENV) $(MAKE) $(SUPERIOTOOL_CONFIGURE_OPTS) \
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
