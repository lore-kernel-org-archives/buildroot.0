Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0146A606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eFpVqqOU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 95A3080C13;
	Wed, 30 Dec 2026 21:57:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fay6BkLSBEAA; Wed, 30 Dec 2026 21:57:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 69A8E80BA4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667873;
	b=iwZCRdZytYfnZf2QZg30bFuoL6JH+93fKCYZ0EHusvcnlpgmYofI0Y0gqqijJbsjabIo
	 OxbZTaqO9QnVtkYlBvsjrfa6Po85H8NkeTBtp9ROg0M9mtpeJzO3ruz49HMjsy5onXKse
	 ef8sBQ0LPjsb4kzYqGFcT3XVRko5NZIAD2E+SFduLp0BXKtlKPkDq6GSrsobzD+hMCIy4
	 +O2NWIXRsFjTlTAFJMxyc53j0Knq01QEd309qb/4B8ceiwtk07APPLylmo0VNFQvj2wp+
	 N86EM0PQp1phfLZi0uCkBF2XYpIqzNHpc54eoWS3/JVbQHjGQrntf3JVUaoc9BCKkvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667873;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:X-Received:
	 X-Received:Received:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-DetectorID-Processed:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=H2fwy7c8zteCIV2WOX+dBzF4TCf1ojLPT54xqFcQGyY=;
	b=Or52vIU3ZkfGYrgP5Dd/MFlh8wTcc1UOno0qPE0U20jCZqIjd4zdpi622IwmI9NbVBb2
	 fmgSVsaW/kSJoMH+BzLJRkm76y9ShFmOXiO5Wzgqh0GfVSWO2dF4ifXIOrQLPTCn9zmUx
	 UKbXyryDWqtVIDEXlPG1xVCwSbQsFl9+kQC3imOySefnxdagz21F3Cdf7VUNhB+4cBwY0
	 N/RFW6ENmIrU4D9MtSYTKX8IdEX7Gb2+gNSZho3Phpb+4ZXvJJO7Jux98kuxUc3YEADCG
	 6gVhdVnHBbrkLsLiEXB0HsgvQAndSD0uTDchjTLgTmcryofHuE+bSyDF9H156L0OZTw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667873;
	bh=H2fwy7c8zteCIV2WOX+dBzF4TCf1ojLPT54xqFcQGyY=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=eFpVqqOUt+hGCVYGWJdRFrWdyv75SLvGezYI4DtYrDoCF1mAadPeqHmu28ubLVeMX
	 8NZuLyCZkDZBokzPzpLz+T6dD+wqndaC2lk7WUx74zx/PwewpHvGGD0YFZgLXrwRis
	 o/cAvWa3TpGg3tnx4Je0UB3d5v/Uc4//QbYsojVaDtEBGljhJBZMWmMivqHwx9pUi7
	 /GhyfhdZ0fFju3kKGN1hX51gxWqCkgjaJ296rdhzvpqvp8f8JgDgjMr9JctvGdCNGc
	 rsv0e8hc/29J+lZQ3SCugxyfV58sNt9SX/ET1WTinzetYovCuMzL37Bqmt8Ypt4kaB
	 4UVS/MF0aeZRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 69A8E80BA4;
	Wed, 30 Dec 2026 21:57:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EA57B3D9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CE52680C0B
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e8RVJrGSBuX0 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:57:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3A1FC80B93
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a62; helo=mail-vk1-xa62.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-vk1-xa62.google.com (mail-vk1-xa62.google.com
 [IPv6:2607:f8b0:4864:20::a62])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3A1FC80B93
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:44 +0000 (UTC)
Received: by mail-vk1-xa62.google.com with SMTP id
 71dfb90a1353d-5f1c5dd24fcso2445310e0c.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667863; x=1799272663;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tH/VSmwJH/CYQOuCLH3huTsjkgF+4YqzTnAWO/HpqXM=;
 b=qiTEArTFeJO0fT1E3WlMRagnaiDDC0QEM+f76KeYhLGOcBu6ROgTxUFkKCZym4HhFJ
 2K2B3smkQcNdRSAP7pvEwoviDiFqATbBETmZIQq9GdTQWrWZp75aOEI4q53TvyTgeQJr
 y4mopW2BjYs/WqNa+60jbf1hR1PZXoh1aKFRJhVU9vQLDZPknnzyKKdMqYwKgA5gt3nC
 qUADBPDUoOn2Ga/4LtRYMuigQZbkghiLQ8qCj04EFHre+XHvqrLvGsZUsH0hRCVRhBwC
 V8s7WQ72KcvrejBWxIdeS3F4O6NI44xOD4lmV1i2BtvvDFk1X6x+JYK1yXhGAjOEiugV
 iPJA==
X-Gm-Message-State: AB4q+uEOPM9IQXLdZaZr4nwsgK0npAz+XqApk75ibE6kn77hWhxopVp8
 RZuVvi01VjZT+s1UQzEN0IXASkBeS/A4OT3VUl2ONySC/qmLvvX+cGtVFQ7ZsYOLUa0d3tRDGrC
 tZ76xOsosiNdB2tl4XPLQSFN8wfqzZhdZVX6qzffqVVaWAAUNRswOZKIoFV/TucjBVLCFjTSYaW
 zo3UeaBe+N8T4mxIxLeeMggh1udR0jYVX2IdTZoAPwry3cJ6pwaIb0qCf/wHMgQGYAoKtPuqD+Q
 3ePiQk4GJ3pWoFJfg==
X-Gm-Gg: AZFdTZcfGV0t4AFM+nlULCUrhrUK1Qx7grNuYLt/S1PVvdm2vbh22ellVTQ2BqQlV17
 FoGI6Js4jVXOSEL+VRaMT30WyRtqQjQgHbqJVtcaxyuBQFgEwGHgiebd5C/qVqNr2wDZ7PwUF6Y
 lCWDRy4+70M/ALHlQQeYRcNqBhuD+CKIiaK42/HzAhoDILC0I2LXxSOgOlH52z4rPk316fhaZSI
 PiWNSUDNSvoXFka/4AhyWUkUAssEq5RcRA6YLO5kHJPQNckjqCvRaIVeJ+8ILCwc7Ql6CaaLPw/
 HZqIR5mHuFdynl/qUOyVH2g+TZ7y4FprAXX4aGl5AsXfIgHS1UsiET4020Om5JEBGOcFT5HmF/e
 w1HLH4KVM+LoF817xfoB4hiyV+bVz/i3ApJAAdwBA3ApLY5nUs8O/v7zuCDXkgEz1DMJmbmKn/u
 hgi1AVUVwzxWB5GPDrnT0yD9F2k3TYsClkGgVBZJuGXVjsLdaCJes=
X-Received: by 2002:a05:6122:ca6:b0:5f0:cb3:8a20 with SMTP id
 71dfb90a1353d-5f1f4bb191amr8253500e0c.19.1798667863506; 
 Wed, 30 Dec 2026 13:57:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-90.dlp.protect.broadcom.com. [144.49.247.90])
 by smtp-relay.gmail.com with ESMTPS id
 71dfb90a1353d-5f1d9049ef3sm1046072e0c.15.2026.12.30.13.57.43
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:57:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso10581450eec.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:43 -0800 (PST)
X-Received: by 2002:a05:7300:5b83:b0:36e:b3e6:ebe7 with SMTP id
 5a478bee46e88-38b2787add3mr37726852eec.26.1798667862311; 
 Wed, 30 Dec 2026 13:57:42 -0800 (PST)
X-Received: by 2002:a05:7300:5b83:b0:36e:b3e6:ebe7 with SMTP id
 5a478bee46e88-38b2787add3mr37726794eec.26.1798667861492; 
 Wed, 30 Dec 2026 13:57:41 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d243a58afsm64404676eec.27.2026.12.30.13.57.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:57:40 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:56:55 -0800
Message-ID: <20261230215713.2274237-8-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 07/25] boot/boot-wrapper-aarch64: needs
 LINUX_BUILDDIR
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Florian Fainelli via buildroot <buildroot@buildroot.org>
Reply-To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 =?UTF-8?q?J=C3=A9r=C3=B4me=20Pouiller?= <jezz@sysmic.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Gary Bisson <bisson.gary@gmail.com>, Romain Naour <romain.naour@gmail.com>,
 Bernd Kuhls <bernd@kuhls.net>, Thomas Perale <thomas.perale@mind.be>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Arnout Vandecappelle <arnout@rnout.be>, Petr Vorel <petr.vorel@gmail.com>,
 Spenser Gilliland <spenser@gillilanding.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Pascal de Bruijn <p.debruijn@unilogic.nl>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 "Yann E. MORIN" <yann.morin.1998@free.fr>,
 Mahyar Koshkouei <mahyar.koshkouei@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Yann E. MORIN" <yann.morin.1998@free.fr>

In preparation for the split between the source and build directories,
make boot-wrapper-aarch64 look in the correct location.

boot-wrapper-aarch64 needs access to the kerenl build directory:

    $ ./configure --help
      --with-kernel-dir       specify the root Linux kernel build directory

Make it so.

Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
(cherry picked from commit f22ee04de55cf7a41368a7be905b15df240aa8ad)
[Florian: also use it for the path to the DTB]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 boot/boot-wrapper-aarch64/boot-wrapper-aarch64.mk | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/boot/boot-wrapper-aarch64/boot-wrapper-aarch64.mk b/boot/boot-wrapper-aarch64/boot-wrapper-aarch64.mk
index 1f43540626c8..5f5d63a76bae 100644
--- a/boot/boot-wrapper-aarch64/boot-wrapper-aarch64.mk
+++ b/boot/boot-wrapper-aarch64/boot-wrapper-aarch64.mk
@@ -16,10 +16,10 @@ BOOT_WRAPPER_AARCH64_INSTALL_IMAGES = YES
 # Makefile.
 BOOT_WRAPPER_AARCH64_AUTORECONF = YES
 
-BOOT_WRAPPER_AARCH64_DTB = $(LINUX_DIR)/arch/arm64/boot/dts/$(basename $(call qstrip,$(BR2_TARGET_BOOT_WRAPPER_AARCH64_DTS))).dtb
+BOOT_WRAPPER_AARCH64_DTB = $(LINUX_BUILDDIR)/arch/arm64/boot/dts/$(basename $(call qstrip,$(BR2_TARGET_BOOT_WRAPPER_AARCH64_DTS))).dtb
 
 BOOT_WRAPPER_AARCH64_CONF_OPTS = \
-	--with-kernel-dir=$(LINUX_DIR) \
+	--with-kernel-dir=$(LINUX_BUILDDIR) \
 	--with-dtb=$(BOOT_WRAPPER_AARCH64_DTB) \
 	--with-cmdline=$(BR2_TARGET_BOOT_WRAPPER_AARCH64_BOOTARGS)
 
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
