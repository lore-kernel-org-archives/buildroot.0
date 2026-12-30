Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC90606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YFGBk7tR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E7D9080BFF;
	Wed, 30 Dec 2026 21:57:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D0GoXu_PerDs; Wed, 30 Dec 2026 21:57:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0F10B80C4D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667877;
	b=SucSEzMjhdVFn9A/LEtgXUkv6Uhmq9aZKK4GujXC/TKSgNqHBQkKTAp6XjTAYwf5e5wu
	 w80lIvdxFo6AlKjzqTe9UKRCI6zEbViRdKfVl2dF0SmMLAFmCv9VwNUyavEQUPi29JuG7
	 ORDXVq9di7j3JCtyJQAslbx4ncDZjiUayUWDBR6Cx4phqlezIEVYUonJD4gAeUkwffvJe
	 UiYXYMKQNHVmoXcolLa1jsmEUI/9f9bxMAKQkMHrawdnQ8s0xjRMjZgVFIgg8ECdObTXd
	 4ZZkjjwIZXG1mCovJhS6omv1H7nmBC6lCNPM2RUpCYSZ0AJHZJY2A60lAiblYguTIgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667877;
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
	bh=UVj0gUAfzn1eovPjfS6kLl00i/kDMynlqTIlkiJV6Qw=;
	b=I8EF2qNlfvIyEI6e/p0T/spkEbTMJIwGFOvgxTKLtiwyn506iMyya5W7EhQeioaORlob
	 CUhmC4w3j5eug0qUJyxZeWfxYOxSVNqcOxQerNyXXwqQSQBTu+SHu72txhasNPsOMPFti
	 CXfEBGglJWbf7FyQiR3bhZktQNRxeseHn8QDlKAJhSAyKeF95+2KeR+dGvhFCznjVWA/F
	 nWcRtPwGfr8tQzF8en03fGK6wfiJmpMi2gUWGLg7rIrhz7WImbOo3FJ6591yFTumT8xbb
	 CHDTPzT32G1+yx1ZVV3xB0W+FztOx2efee1cpVN4988nrpRaATbZGzXavP1kuK20PEw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667877;
	bh=UVj0gUAfzn1eovPjfS6kLl00i/kDMynlqTIlkiJV6Qw=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=YFGBk7tRXAxnbA1BoL3WURwVEnCa4geAcKoRHKvgxu6oA/W1EIYOeCry9ZaY7712Y
	 70TVTd/K0PcS6o5lpkGnHwNQPfgZV3sDl4HsLdFuG0ptOeLFMXUse8kppnxQv9wHyn
	 7i5sjpnSrbsa5tHT5Cxkg+9vQ/S5lEdIwnDQ+bt6520dUhlY4pc2N0PFwyNUEszwvM
	 VjenQh1nq+EJTFJki2BkcRGJFUHONFXXX8HFnwG0QAOtZO8PPU5eZgjORciTCErYlQ
	 rNZZTdAKkoMt8e9s7zaycRgO5ieuWdpxL4BRDkaee5rj2FZrfBrQKqJHPG66C/yj7y
	 6nofH1Qhv1Oig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0F10B80C4D;
	Wed, 30 Dec 2026 21:57:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A7D5A1A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 82EF380BA4
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dHJtUmuSVvmL for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:57:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BBF5080BAA
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::963; helo=mail-ua1-x963.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-ua1-x963.google.com (mail-ua1-x963.google.com
 [IPv6:2607:f8b0:4864:20::963])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BBF5080BAA
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:48 +0000 (UTC)
Received: by mail-ua1-x963.google.com with SMTP id
 a1e0cc1a2514c-9a3703e7e96so3591721241.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667867; x=1799272667;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eHmRkd2FoyH21Dwp6q/rCIiXNEPlA8Sm5xUMTcYW8Gg=;
 b=fdW2m5CrhRjbzTsxOnsmA+lv4HEfepgAojEky2qDs/2R0r7l8uu6UJlFuLE44CklC7
 kLdi4QW1Mg/U4oDvXAb5DBl4DYnMldhE70Lb4X2wgByjW6cwhhGVh+GhwAzTwr52i3NU
 oNO46/KS+Yin2st2kj4MyOyHV9a4UFiW0nvb0o0Dkad5eZSJ6qTsSyM3el72xKUcj6+Q
 iiHKRGPqZZHNYyaVDacabDZTP2cB3C4RgmCxDESjrmFsaN86eV5sBeHItCCB5ui6x/Xw
 y8RG6CG320IebOmsx7gO8S6EKKsnqWe00383Nt2/fIX0nKegntrPS3MZjajVyr7C5Sob
 RE4Q==
X-Gm-Message-State: AB4q+uFxbK+xwj3Y50kJ+SiiUSg2agw1T2Uv2FBz1UHCnAaNtNWnbj/C
 75WCGbpwN23GXlnBp96UchydnAhI2iLXJBtP/l+S7mMOpgNftD6Mzl3so3evem/pSxQoGzfZcr2
 P5D8u2MSbL/CxZs4qrfrKzzR9dNjoRDLOgJUTqUStvQN0Tw9vA+I2J8goIoLoa4tF/CfVvVfoau
 SqOzF3Yx+feGad+maOBM6F2676mOcqfEMal0GF+b3Z3rMIM0uvnaPpDOVXnmhQ439pnFgURYaDa
 m9GsVoPW4IfxSpMaA==
X-Gm-Gg: AZFdTZdwfB7Ow38bEYPdHi2PdSjqczfNVN8PfNawWQ50ZByJr4RBnZLNVi0ooXrl1dk
 3nou00xcKe/MAVMId7+pTsNFTgyJkjDbxbaZoLXoEeDr262aJMqkSNoK3NY8xy0YNVd+PF+T7N+
 HtQqnhEMNWjaKYA5VYre9cnbd5B03LWIPshenceVpp4YY/grHDUfDXchihnKqy71QK/GkfdglBw
 EK+Y6q3b+w48e71CSdoMabdyMxI67i/FGPn65uGBTod6XIysOBSvsHEAUpaIjLcXmVntpbaJxom
 /88ytcclvPXOP9jiA2Sb6VV7sPhL58suMe+Qv/Q2J3u50Z4+BxG08BG4Sn5NAAF0wvhnOv9WU9T
 ta4sMjLsy13OiFLF6XC/T3P3kvlzh+FqsA8l0YrHVbI4Qvg+Lytn8KBhglfsj9VIoGm6btyeikJ
 J1e+mWwJ8YxdxZogQ/La7fhsg0jC9F3qSHGPbt8pVCCzscoQO3
X-Received: by 2002:a05:6102:5801:b0:7cc:115:ddf4 with SMTP id
 ada2fe7eead31-7ddc00a5126mr8203962137.25.1798667866980; 
 Wed, 30 Dec 2026 13:57:46 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 a1e0cc1a2514c-9a35925b9c3sm1726262241.9.2026.12.30.13.57.46
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:57:46 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-389fc8cd3c2so11021730eec.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:46 -0800 (PST)
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id
 5a478bee46e88-38b277f529amr39344507eec.32.1798667865860; 
 Wed, 30 Dec 2026 13:57:45 -0800 (PST)
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id
 5a478bee46e88-38b277f529amr39344436eec.32.1798667865071; 
 Wed, 30 Dec 2026 13:57:45 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d243a58afsm64404676eec.27.2026.12.30.13.57.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:57:44 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:56:57 -0800
Message-ID: <20261230215713.2274237-10-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 09/25] linux/extensions: point to proper
 _SRCDIR and @D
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
Cc: Gary Bisson <bisson.gary@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Petr Vorel <petr.vorel@gmail.com>,
 Spenser Gilliland <spenser@gillilanding.com>,
 Mahyar Koshkouei <mahyar.koshkouei@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Arnout Vandecappelle <arnout@rnout.be>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Thomas Perale <thomas.perale@mind.be>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 David Lechner <david@lechnology.com>,
 "Yann E. MORIN" <yann.morin.1998@free.fr>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Pascal de Bruijn <p.debruijn@unilogic.nl>,
 Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
 =?UTF-8?q?J=C3=A9r=C3=B4me=20Pouiller?= <jezz@sysmic.org>,
 Bernd Kuhls <bernd@kuhls.net>, Refik Tuzakli <tuzakli.refik@gmail.com>,
 Romain Naour <romain.naour@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Yann E. MORIN" <yann.morin.1998@free.fr>

In preparation for the split between the source and build directories,
make the linux extensions look in the correct locations.

The patches or scripts are located in the source direcotries of the
extensions, so look there.

Also, the externsions are run as part of the various infra hooks, so
they have access to @D, so use that instead of LINUX_DIR.

Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc Christian Stewart <christian@paral.in>
Cc: David Lechner <david@lechnology.com>
(cherry picked from commit 301dfb34380dfaeb5c32e71758aa1c3706140301)
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 linux/linux-ext-xenomai.mk | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/linux/linux-ext-xenomai.mk b/linux/linux-ext-xenomai.mk
index 5ec6891bbf20..0ebb771d8940 100644
--- a/linux/linux-ext-xenomai.mk
+++ b/linux/linux-ext-xenomai.mk
@@ -27,8 +27,8 @@ endif
 
 # Prepare kernel patch
 define XENOMAI_PREPARE_KERNEL
-	$(XENOMAI_DIR)/scripts/prepare-kernel.sh \
-		--linux=$(LINUX_DIR) \
+	$(XENOMAI_SRCDIR)/scripts/prepare-kernel.sh \
+		--linux=$(@D) \
 		--arch=$(KERNEL_ARCH) \
 		$(XENOMAI_ADEOS_OPTS) \
 		--verbose
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
