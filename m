Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 151FB606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 14:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bG5UTplr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E1F4240A51;
	Sat,  5 Dec 2026 14:03:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NON1VupzaZHg; Sat,  5 Dec 2026 14:03:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1014040A47
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796479419;
	b=REwRvUBwgI7FDtMvU1+Z65OxvPZizyLPnXjvf5l7ZgEKu+a8/uusw+DIEFvWRgsMOAsi
	 F9ksmPBcEpgg89XYgYw11L7X4eGBBeiuozc/TSu7D5FPHVKQVdFaUPFG1hNEsoOhhNt2K
	 OItcjQoM6X7CclHG6io3UQIaXi7yXnU6Ps/sm/ntd3mi7idZJbTQ2cGw3EnYvOIUMGzl9
	 XkPeW17lIQ1mTRhvZ1rIi0IuZHJ2SaNchZ4isLxNZ6f+rzDS/Euey4uMxr5c0P1/Hj82w
	 Q9K45tqaUZSQcGXEEvmHqsTSwENsdzEHKg4fbZZqSCBgmg13ycwsFhs5ndyUwMmgslg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796479419;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=AXD/jYKjdUQMkY3S8hkwHeB8wMf191/iMjWUoyV/G5k=;
	b=UhT5HdTtY3+PIN5kz0zKBH9VJMpFn4O8bxeqFi4RPcO2rb43+RFfn4Bc22NIBLmsmgW1
	 VHtEXIHMx0K7enjNkRFs23xuUH40upZmj3+EJIfIXc1rDwwEzmJroAjrrIymbl4K1cL3f
	 dd17WlSk/zwRW4BsMFZ4cG1CEhcWqCe4pch0ssUKJ1ApczuMyJGZjMOVJVhQygtudyLcd
	 Bo4cfwkxlhYt8vx2Isl8zf3dEHa1AxpgnuVPjrM6mliCOLSL4CVD8nGyb2RllPEq7+3jS
	 JJOP8XX0AJwXHvSYk58dzm1Zw/kd6/JcsaQnnWGipRAarkqQCImhbrx5gXSbilWE7qw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796479419;
	bh=AXD/jYKjdUQMkY3S8hkwHeB8wMf191/iMjWUoyV/G5k=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bG5UTplrZm8bc9rIF/pdof9/ky9W2LGSdJFu2BPnnDJ5fjaO4EHiLuMJyYCdBRYHX
	 /kNb2rQlcj7u7xRjaS9HPN7T98hskajWMWDZXoVcGdANLalWsJ3cG1dMJPqkqOm1vX
	 1qPVIaHEcO2Sh4B5IKyyfrh7XpPIKS9RYe89GZ1xPbv7jAfjrw14MLgLiPm0Hiq8jp
	 sRoko00GTw32zBL2jqo2Brja2SFmm0OG4vnMZ5NoXZSGM2cNmX84EsRZrisgJVorey
	 hEW93+vh6WB3Xh2/LOXPKkdfkUPFsdoCrT8qCMMQ/a8KqSv3bvdBzO6SMMwn1pT4a5
	 O7W5P+MMvUnyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1014040A47;
	Sat,  5 Dec 2026 14:03:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B34FA2A8
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A303660660
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mrp12D38xsBY for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 14:03:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7A10F6064E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=209.85.221.53
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.221.53;
 helo=mail-wr1-f53.google.com; envelope-from=thomas.devoogdt@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=devoogdt.com
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7A10F6064E
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:33 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so1232816f8f.0
 for <buildroot@buildroot.org>; Sat, 05 Dec 2026 06:03:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796479411; x=1797084211;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=a+oNBv2Ts+9WzsWzTY49RcjnKT3RK47o+ZR3OrnZ2Qc=;
 b=cURsxOFEfFlu5QpERX5F7R++2zeybNAYhAzIabTn6i++FmifzPv3EkSrQJknM02HaA
 frBttsd5xXups+BYruINVQv7LZ3sbya7YM5PshR9//+rX/I6UYIuU2wGBcrvcKLsRbaH
 pouHQttZmZLXSAxa+RMLxvfngPFPKibnmupePIyV7asr3YZ2pyrVLeN/0idkCPNWu6BQ
 wk/OT6PJAL88gMTwKyZ7znypWEFwFc/g6+iZI5/WEctjlRusGt/FgrXacd8v09hcRg2T
 awv5NGK6Zdh0/W9lu9iEpf9PUCaPF2Zt60K/dLJdKK95nbiNAEqCUhjtu8fUupG44O0L
 OQZA==
X-Gm-Message-State: AB4q+uGSo42B8PQ0FswonMCCWK5COc3/wOl6jYIaZUb/f2/r1ZoOEXeC
 KmAl5l0xZA95iLow31kBFAVpVjcsDCSb5kTtZK97HJ7qt49ML/E6dPVasQieA45lrSZb8w==
X-Gm-Gg: AZFdTZeigR0/GqpqqfatTvs1qTRqBm0lbYS+duzdMOxGlulgD/rRDQL5o1MDV3/1trd
 EYNfyD/MocpxuQF2qsQjYAH9JVLPvf5qWNyRRtRMY6orhe+gOgTeWR62qY3Z9h1JlFVdAxyy+U7
 24GW6BO6OjhzB701Z1iC3a2VDjTdmozqt8rvO67H99UHHhc/4PQWPZxFgJiav5a/iWcYtEF5fwD
 HYy/02oBq45yY5Q8Uqvq0gyydYl11BCMDj0Uwm1D46sDa+RpUkZcR2SP/My2cPGS+akk/tu+qYu
 SxFBLmubBcDsA1+RgtF35amFNjNVf9zWhW09Cw1e3tv+YVBDS1OTRVmWRtgl8agQy0/8RnsyNGs
 UjmfCy46T/NzGBy2uXqYhD9KP8K5JBRaiHha8IL0mBCzc8RTaY0fJHI7vK1ZuhcqQGtBUiTt9Re
 wvB2cRui2/94gL7onfhFYXM9R6U70Q8SBzuekkGsuTyPvL50nFBfKgtwPTiQ9pDcXHKi5GMyujk
 wSmJrfooq0NyoNB6Zm0pkoIm+Ntw5bJWwUAWH7vFNX/5jBMOaupvFkfDhLlWd+B8xg0WqnhMUBz
 7bXdZrodubMCqn/QiruAOBA5VvRqVnj0IW71u6g8DiZvPDKhdUOSa85iqDStu5ZrjwVQDxKpEdC
 oYWrhl+Y6aPq912yer9Gv2WOLeixLJPhtUA/tFaphZJwz98TVHI9WU1kctxa7r2aE
X-Received: by 2002:a05:6000:4b15:b0:488:7496:15b5 with SMTP id
 ffacd0b85a97d-4d1eaf3ba1bmr9837114f8f.47.1796479411379; 
 Sat, 05 Dec 2026 06:03:31 -0800 (PST)
Received: from KORLIN44614.barco.com
 ([2a02:a03f:eb5f:fa00:c0cb:2a56:d41a:ab8a])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0f6sm9246756f8f.31.2026.12.05.06.03.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 06:03:31 -0800 (PST)
From: Thomas Devoogdt <thomas@devoogdt.com>
To: buildroot@buildroot.org
Cc: aperez@igalia.com, fontaine.fabrice@gmail.com, gregd72002@gmail.com,
 joseph.kogut@gmail.com, ju.o@free.fr, judge.packham@gmail.com,
 thomas.petazzoni@bootlin.com, thomas@devoogdt.com
Date: Sat,  5 Dec 2026 15:03:09 +0100
Message-ID: <20261205140310.2400263-11-thomas@devoogdt.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205140310.2400263-1-thomas@devoogdt.com>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 11/11] package/yq: bump to version 4.54.3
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

Release:
https://github.com/mikefarah/yq/releases/tag/v4.54.3

Update the Buildroot Go-vendored source archive hash.

Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>
---
v2: regenerated for 2027.02 release cycle.

 package/yq/yq.hash | 2 +-
 package/yq/yq.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/yq/yq.hash b/package/yq/yq.hash
index 519d1c9a3ea..8ab20d67ef1 100644
--- a/package/yq/yq.hash
+++ b/package/yq/yq.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  291334bc00863c144098b5b0a723a5c769df115c46938e17920917aa24776591  yq-4.49.2-go2.tar.gz
+sha256  b743c99e06ebece47144af3cb5db861c1716ad1de8198270bd1eb701de2e6fb2  yq-4.54.3-go2.tar.gz
 sha256  697db34dabb21562fe84487a2ccd031fbd45382b89c2cbdec8ef31682c486040  LICENSE
diff --git a/package/yq/yq.mk b/package/yq/yq.mk
index 5aa8133aad2..765fb10237c 100644
--- a/package/yq/yq.mk
+++ b/package/yq/yq.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-YQ_VERSION = 4.49.2
+YQ_VERSION = 4.54.3
 YQ_SITE = $(call github,mikefarah,yq,v$(YQ_VERSION))
 YQ_LICENSE = MIT
 YQ_LICENSE_FILES = LICENSE
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
