Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB36606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BI7PA6Kj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 62ACB40CAA;
	Thu, 24 Dec 2026 10:59:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X56_3ck_PdFr; Thu, 24 Dec 2026 10:59:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6F14940D72
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109971;
	b=LNmbML/HDNBc6HFOGXcBr/aC1sRJqZh1f0ASYmpdF+4MV/Fjshpxoa/PSmVj0yA+xtfk
	 ijsmbH5XFfj1fJ62lIq0gq7IJCQz+jSSQGZe06hblQnr02tatn3Wox/Xy6IB51QAEA/sl
	 V3lmwEnH/h5S4ntPqGDTg9Ypxq5lDDJyVRdnyuoqXgd59OW1PvIUGeZolSb1fhmGp20/D
	 p5NteNGDixTqz/UlDPCYyxUPWn9+XkgWq+NGrceApTWG+hEsr5rOuBLQQtgGZ1ACOgJSS
	 ffsPl2/Sds1ZsS30p/ecJAeZgWfGcfDPXIPAlxF5ElG68RmNQdkSYo6pSME4bmV3pqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109971;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ySAkN6daPmXsW7bhAMzIItCQeGGk1i9uQa9kw/hPixU=;
	b=SpFgHGeEN0vkluhI9EwRyS/D12bhOHZ/Q8lgsCaFJY9v3HxHslagu7vZO9/u5K3vX9gw
	 DqM+oNroEflfpovzeAJfBkd2E/7eYxzRroI52sWOMaTApyCfnbVpVXMAAWiykAzg3zLUj
	 LbXoC6Jvs/TyACkDofxMFSRLHbH0f2lfGDd1lvIO6gEvtHqJCj4AfT4poebQZvh5tV+fN
	 bPwRQMjxuXjnl1DTyhATiTp05Hz817jipjGUEpJ6vY3R+Fp8wHNVU8luBZDIwD2IhcY4q
	 9hLp3Ql//s0oEkk+Q6rqmAaRAUzqojx3Zh1aBvAWMfKMo43dekaYEJiuGe1CViTq9Tg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109971;
	bh=ySAkN6daPmXsW7bhAMzIItCQeGGk1i9uQa9kw/hPixU=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BI7PA6KjN2AFooHnF2Ge4aDEizqDcCUwXAZ0at5/etjMpkHi+pDlU5M97XJrAFZAv
	 Rwox9AO5wd+mKNmDXGvAXoqaNVhqIz6VvzEL998OG5mepbfryuPU3og/3zgpcytoDu
	 uLGjfwGWW1+vPIMY0Vf40XxmYymcMcTTTLV6loiJxhd3q4AcBEIcf1n/+JZQ98yjZo
	 6gAnblA3H3YCGWu1DlMDqSYAaSeBYzE2Mf80pLxXCfD+vzvNict/Qa/dksrLcqwqP4
	 cYAGF0H3iulfUczNEkt0U6tlw1apJdtrP3OFEM10YiYbySiuA5nuwKNXbuNxey6EUl
	 HKnUpi3//HD7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F14940D72;
	Thu, 24 Dec 2026 10:59:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B2FF330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1D62660C26
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yWZcyPpwI1gY for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:59:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B6D29606A9
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B6D29606A9
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:25 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so25250075e9.3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:59:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109964; x=1798714764;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9HaP0RAr6OxFsKT2O0P7a5iwr2YdvsWOcTlLhxyckr4=;
 b=UCJmUPJ/gO2yg5mqC3BXlw2VJLEU/a7lLFfHRaMdo95L/ocL0BVdgN+N4ld4/tNRp/
 ydIx/hbbV5UK+2dfabGeqGnC0mC9/2GMrb0a1yGiCJ2Bk0RfOFH2DWQWUA/63ci5b1Qd
 n4yX1tq9B3OIwsSPH3Lrpp3nh5wDWwCSZPJunTYKL3uN8BEUxSDGNdY0tABqkaDqq7Ev
 9aEB7CoFLZjZvGDxMdQ5bDuHHmpzjvlgpxb4xrGlAmBT1yl5bbPw8u92tVEddKUXP25M
 ilMYrdgcoXHN9inFGtMPCL8r9M/oL8lIHdz44wc75WQ7a7/bZ2fEUg7wtOikhAS3aW9g
 09BA==
X-Gm-Message-State: AB4q+uGOE2qE5SoZFEb8g4bQnPCpVmKOcVLN0pQLSipBSrRz1k9YZ5NW
 /5jsM5GGENItdBovaJfV5FxcEL6opmey8+9Q9laDA7DDpJMWq5tLwstHb/yPFEXPxcwZPRzGzoi
 Mkcr3JaY=
X-Gm-Gg: AZFdTZfa89ioPTt2Fe61jlNYCaJePnqc3v2321/f/mmgAwrtkTs7BfQywjuvyx7HeIP
 XMfzcQOECVXd1I3Ryb+PHrYohlEwgmR4CJ0wP9z7f81uPOW4TRUE9H/EuSUKrM/JKOi3nXmn7Mz
 lsmqx4ndRFZ6WI5qoWkx2KcLVSDntdBzTqembREIzoNHYk/JzCJrC0vjVXqLI1iU5DZtVXoNBHU
 Q+GKDgI/WNLz/fe/MPF+mtQxZ3niLGpBxH3eTumVVzf9719acwZGDd7WcHhfqSFUJZ3uYDzgdDO
 kap6ZCzEx2oMz/WkRUZkaf8NTbbRzo/bygJGM6x6u5yjmtK78PGPb67f2AcSVwJPVf6WiIHpfPO
 RqZ4hv71QRrI0MS5MNta6ZkokAoSngYEpz380jaUn7IsbiGiilSP1fzzvRk5oHGx85Jg7LbPGe4
 YSjLWUJ7WTAVyGRHcnWe/vjjaao6ThOLw+He600jm5NjfCM9Ae3mTyRvEFHD04CaApt/uUic6ga
 X+LhL0hy3RcSDldm3wPKqAMdgKKzUsM3klmzMIe4HL7PGQxX2J5YeYbfFFRGkjvra1LG+h/Z3Yx
 5J5X6gMknlN8bMpQLatFaoc9Eel57hxoOyNpk7rnAekmGyrnPbyF
X-Received: by 2002:a05:600c:4ecd:b0:4bb:5c92:ce22 with SMTP id
 5b1f17b1804b1-4bdcf8b9332mr156379275e9.8.1798109964282; 
 Thu, 24 Dec 2026 02:59:24 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm189866375e9.0.2026.12.24.02.59.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:59:23 -0800 (PST)
To: buildroot@buildroot.org,
	Titouan Christophe <titouan.christophe@mind.be>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:59:21 +0100
Message-ID: <20261224105923.689976-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222155740.740450-1-titouan.christophe@mind.be>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH for 2025.02.x] package/bluez5_utils: add
 patch for CVE-2026-105460
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> This fixes the following vulnerability:
> CVE-2026-105460: An out-of-bounds read vulnerability exists in the btmon
>                  Bluetooth monitor tool when processing crafted HCI Return
>                  Link Keys events.
> 
> (alternative to commit ea505a0322263cd73ac78399d2b71ac304caebc2)
> Signed-off-by: Titouan Christophe <titouan.christophe@mind.be>

Applied to 2025.02.x. Thanks

> ---
>  ...tor-validate-return-link-keys-length.patch | 49 +++++++++++++++++++
>  package/bluez5_utils/bluez5_utils.mk          |  3 ++
>  2 files changed, 52 insertions(+)
>  create mode 100644 package/bluez5_utils/0005-monitor-validate-return-link-keys-length.patch
> 
> diff --git a/package/bluez5_utils/0005-monitor-validate-return-link-keys-length.patch b/package/bluez5_utils/0005-monitor-validate-return-link-keys-length.patch
> new file mode 100644
> index 0000000000..4d5514c48b
> --- /dev/null
> +++ b/package/bluez5_utils/0005-monitor-validate-return-link-keys-length.patch
> @@ -0,0 +1,49 @@
> +From 6475b75e7e0e4f62b032e743df11a6f76836d564 Mon Sep 17 00:00:00 2001
> +From: Capsize Security <contact@capsize.online>
> +Date: Mon, 26 Oct 2026 21:28:21 -0600
> +Subject: monitor: validate Return Link Keys length before parsing
> +
> +return_link_keys_evt() loops i < evt->num_keys dereferencing
> +keys + i*22 while the dispatcher only enforces plen >= 1.  A crafted
> +btsnoop capture (evt 0x15, plen=3, num_keys=85) overflows the on-stack
> +packet buffer (ASan stack-buffer-overflow in print_hexdump via
> +print_link_key).
> +
> +Reject payloads shorter than 1 + num_keys*22 bytes with the file's
> +existing too-short-packet idiom.  No integer-overflow hazard: uint8
> +promotes to int, max 1+255*22=5611.
> +
> +Verified: pristine HEAD btmon + crafted capture -> ASan
> +stack-buffer-overflow; patched btmon -> 'too short packet', exit 0,
> +ASan-clean.  Boundary matrix (valid 1-key, zero keys, exact-fit 2-key,
> +short-by-one, num_keys=255) all exit 0 ASan-clean.  make check passes
> +on the scratch build.
> +
> +Fixes: 7d103ce15295 ("monitor: Add support for decoding the return link keys event")
> +Assisted-by: Muse-Code:muse-spark
> +---
> +CVE: CVE-2026-105460
> +Upstream: https://git.kernel.org/pub/scm/bluetooth/bluez.git/commit/?id=6475b75e7e0e4f62b032e743df11a6f76836d564
> +Signed-off-by: Titouan Christophe <titouan.christophe@mind.be>
> +---
> + monitor/packet.c | 5 +++++
> + 1 file changed, 5 insertions(+)
> +
> +diff --git a/monitor/packet.c b/monitor/packet.c
> +index e2f0073e5..8a0e49ff4 100644
> +--- a/monitor/packet.c
> ++++ b/monitor/packet.c
> +@@ -12224,6 +12224,11 @@ static void return_link_keys_evt(struct timeval *tv, uint16_t index,
> +
> + 	print_field("Num keys: %d", evt->num_keys);
> +
> ++	if (size < 1u + (unsigned int) evt->num_keys * 22u) {
> ++		print_text(COLOR_ERROR, "too short packet");
> ++		return;
> ++	}
> ++
> + 	for (i = 0; i < evt->num_keys; i++) {
> + 		print_bdaddr(evt->keys + (i * 22));
> + 		print_link_key(evt->keys + (i * 22) + 6);
> +--
> +cgit 1.3.1-korg
> diff --git a/package/bluez5_utils/bluez5_utils.mk b/package/bluez5_utils/bluez5_utils.mk
> index e3b47e1e80..53b5410516 100644
> --- a/package/bluez5_utils/bluez5_utils.mk
> +++ b/package/bluez5_utils/bluez5_utils.mk
> @@ -17,6 +17,9 @@ BLUEZ5_UTILS_CPE_ID_PRODUCT = bluez
>  # modifies Makefile.am
>  BLUEZ5_UTILS_AUTORECONF = YES
>  
> +# 0005-monitor-validate-return-link-keys-length.patch
> +BLUEZ5_UTILS_IGNORE_CVES += CVE-2026-105460
> +
>  BLUEZ5_UTILS_DEPENDENCIES = \
>  	$(if $(BR2_PACKAGE_BLUEZ5_UTILS_HEADERS),bluez5_utils-headers) \
>  	dbus \
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
