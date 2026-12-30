Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2187A606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n8RGhOkW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EE27980BBD;
	Wed, 30 Dec 2026 21:58:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MDi6wA7T0Mqq; Wed, 30 Dec 2026 21:58:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BB35780B83
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667883;
	b=s8GHVOEtXylijEi78MGL5g/ocgjTvX2b91CS+F7dOgwEyVTe838Fz1Iyp9+CmTkrLqkQ
	 RNR2OzAChppZkdxwNlZEuqUZf8Judru2Iaze8pGHX2nRakcSDWTm7ireC4nWXncgA/UEV
	 V+m/NVXcHy9iIGMj20RWQx4y2YTOxVuZ7Ll2n7LeSrNVCaFu87yiNg/ys5wf8+DE5yNCu
	 Q9d5K57OrZ35uuwdcQUw/XmP0c7fGmA45sIOMmoELNYsysMLiWW0EIxo6KGobRbI+gEYv
	 9UO5cU2bsmuJTRkj13B+Mk3AdeotUSFRRB5G5cH6/z5nHNoSdj4mgidByluBHsx0B3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667883;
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
	bh=jL/ikJAf/DLsNd0ryhXLUbL42Og7RirEa9WJN3QVbDM=;
	b=L2AzLYAJqBpravELOag+s37TythqlxhPyOfuA+Qp+H5dO20cgHIPW/UEvCYyKBfY2tLv
	 xSvCttCXW9DamQ1JfpK6RH+zWBOGHDnTYZF5E0JiNIB+ynp5k+UtjTQIPK9KLHYXoj8an
	 mrVluEMVPhnSzjciX4dqepDlVfbfQ0TaRYJ8l5bkWVM9dElI0g/+UW2zOAGM5VSPTAWZ7
	 MZTPkNcSBByTf9o1lk1w++C5WIvTAQYpQ8GwcMMo+X+nZOlB2hu5O0ApXTXzFVdBgsxuT
	 IGjv/fIKACDFM3+0z/jHM/EFlH8GAZceW5OB160GjEjAGObVgQBsQ7fdp5MjVLu2peA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667883;
	bh=jL/ikJAf/DLsNd0ryhXLUbL42Og7RirEa9WJN3QVbDM=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=n8RGhOkWakQNGEH80Aa1aDrt7B2tqz7w1E9xqZugJG20dno2V1rY2VdxqmieIuuga
	 pcFqMb6FC+SyIzMCB/nA8A+0zKPygdPaR/SGP9TL8HF+lsqaumFzfQkacsCFAEypEc
	 UBYaCYrWxSrGXj+SI0IyVmlwx48/1Ou1d2/ZGtQI4U3Ayu2oCzUlOdLKLKBQzx1N5n
	 2vS6o/Z7Mk8p4JxkxGdtyMegNPrTDIPNdGGVw1mUon8e9nQxkmfeY7hriRhbDjx5ez
	 0ZHhh4/bKPQjH7+lTxAbBqjlkIP7R9tkBHu15RxxsTNG3cXzDIIuxpKyFYCqqLLvlA
	 om3iEBd8u1Rlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB35780B83;
	Wed, 30 Dec 2026 21:58:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 340873D9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2591C405C0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8ODlc3-JtF_P for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:58:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5861F4051A
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::e64; helo=mail-vs1-xe64.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-vs1-xe64.google.com (mail-vs1-xe64.google.com
 [IPv6:2607:f8b0:4864:20::e64])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5861F4051A
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:01 +0000 (UTC)
Received: by mail-vs1-xe64.google.com with SMTP id
 ada2fe7eead31-7d2bf046ceaso3734524137.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667880; x=1799272680;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AJ2FtUGnTdsmf3D8TZAhO4yiHNpEhS5CaoigBJwjEPw=;
 b=ZqlQDJZZUjCEaDM4haXJsRs+pugNCquwmXgvfNkt/OpaF3YzNlxDif1i5JTiBmLAKV
 PvRjZfB5sndl9MFgA18HcusEn2ghaRn4nDN1C/ld24B/Fwt2F5ucaUxykbJMSSEEAqhE
 QOIaYJn1DQgFX79cQPTDkTQ+/j7W6hy66vO1WTPP5WIPHFqJf5Tq1iiqPhowhK4hgoHx
 bYx8lQwDJ/Jdd/jKw28qzUj9stJVKW/aDW95UZApUWcLiP43u4HJTMuCvwsZ4hpKl6SF
 FtuRn7hazt0VYnTOixR8mrXa1R9ASubIgwsg99mTRhby9wt0HsrirdIqBa5Bya+8Md63
 hdMQ==
X-Gm-Message-State: AB4q+uFo40rm/R+3xh8SFX4QG7EpCJ1RrctMGN6/W7I3W8T/j5ydsO8g
 hJ6/WHWfLIXR1tBUWGk0k/thhatNcGkvtsOYYcKszPyqndWFsedm+2ayC30WdCRazc2Alf+rxcE
 +c4S+SGq5TCoVSk1tpDeRTwuepHfspzFiU4aMfqExyBmRaBkuDrvdVvs1pFD822ncCgJzgzgZfR
 tHYqlE23Sy/GtJKW2T4gmtvKX/OcMEcLS5ZrVDhHgQUuumfjfWhRhgcvcZQa6o8+znT0UZoVlCW
 RRy9hMPTfBcnV6YrA==
X-Gm-Gg: AZFdTZdUfgrw+fHhHqwaKgf4seUzsmDbESe6R5JQ59C1nIMVgIfscdrvGh64poK68Ah
 lqeXGqth6j+NgFKDfIompClIS1+FuXVqZUH4E/ah3TaCw8Gx2R8ncbcCR9PvH4+vgyM5AYdQm40
 8YNnZQocZG64oIV1179H/FTiuOc0mMV1R+vUQSknuKC22kDzekNMsrgHDdPWvzro+VdLHq3UnmC
 kWnzXuY3RMk95v9ybxvM/9atii3/shGd2g+25B4LcSYrPJsO1ORPelEMzs0bKyjRKen+TWHUCdf
 qzbSoXWwvdDbaHNSEhuPn6N8fxaR+arPwfAxz8Kyou9rAL8VgWfBYoLt/JVw/XDcrCOCPn8m0dS
 51BjMHY/+OX43We+zw6EBqXwo7bt7lLaGlcKIlZSq5qZRIq/50o290q6PqQB25bC18zL+EctnxQ
 G/D3YvHx8cQqASSAmRiuN34HcAG66odfDis6+aIVOe69KAkkv9
X-Received: by 2002:a05:6102:5801:b0:7cc:56a:58e5 with SMTP id
 ada2fe7eead31-7ddc00a9ca3mr8614036137.37.1798667880034; 
 Wed, 30 Dec 2026 13:58:00 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 a1e0cc1a2514c-9a359240560sm1897943241.6.2026.12.30.13.57.59
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:58:00 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1d46385cce2so5280314c88.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:59 -0800 (PST)
X-Received: by 2002:a05:7022:b051:20b0:1b5:8672:bf99 with SMTP id
 a92af1059eb24-1c9b8b31e9bmr28513535c88.19.1798667878186; 
 Wed, 30 Dec 2026 13:57:58 -0800 (PST)
X-Received: by 2002:a05:7022:b051:20b0:1b5:8672:bf99 with SMTP id
 a92af1059eb24-1c9b8b31e9bmr28513491c88.19.1798667877409; 
 Wed, 30 Dec 2026 13:57:57 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm98864370c88.12.2026.12.30.13.57.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:57:56 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:56:58 -0800
Message-ID: <20261230215713.2274237-11-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 10/25] linux/linux: LINUX_VERSION_PROBED
 should run from build directory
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

LINUX_VERSION_PROBED would be constructed from some configuration
options, like CONFIG_LOCALVERSION, so it needs to run from the build
directory, where Linux' .config is.

LINUX_DIR and LINUX_BUILDDIR are the same directory, so this does not
change anything: it only makes the intended directory explicit.

Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
(cherry picked from commit 0323ef5ceb5b5968eb9f6f00cbe26cf089a4d252)
[Florian: mention that this is not a functional change]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 linux/linux.mk | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/linux/linux.mk b/linux/linux.mk
index 49325a3a07a9..db1c09a0a6f2 100644
--- a/linux/linux.mk
+++ b/linux/linux.mk
@@ -197,7 +197,7 @@ endif
 # Get the real Linux version, which tells us where kernel modules are
 # going to be installed in the target filesystem.
 # Filter out 'w' from MAKEFLAGS, to workaround a bug in make 4.1 (#13141)
-LINUX_VERSION_PROBED = `MAKEFLAGS='$(filter-out w,$(MAKEFLAGS))' $(BR2_MAKE) $(LINUX_MAKE_FLAGS) -C $(LINUX_DIR) --no-print-directory -s kernelrelease 2>/dev/null`
+LINUX_VERSION_PROBED = `MAKEFLAGS='$(filter-out w,$(MAKEFLAGS))' $(BR2_MAKE) $(LINUX_MAKE_FLAGS) -C $(LINUX_BUILDDIR) --no-print-directory -s kernelrelease 2>/dev/null`
 
 LINUX_DTS_NAME += $(call qstrip,$(BR2_LINUX_KERNEL_INTREE_DTS_NAME))
 LINUX_DTSO_NAMES += $(call qstrip,$(BR2_LINUX_KERNEL_INTREE_DTSO_NAMES))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
