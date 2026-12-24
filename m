Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2286606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AUOMroAE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A04988114F;
	Thu, 24 Dec 2026 10:58:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QlBtjqCwSu6a; Thu, 24 Dec 2026 10:58:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A666F81151
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109923;
	b=VgYry6weuSrXSOL5kXe2739HtJmxl++RDm1wQbsk7f7uYqhBqF9rB2v5aZZdmvnOeA6Y
	 NzHCxqJAeoGZ5Esh4qM5l2sfNOzmVUw5vMpF63L6q95Ok2N2d0jZZBp8wwtsek7FXFzbP
	 hrU4KYyv1zYlPO0GCbqwLxDLij6/O2m5t7ADeZbGcpWYo4AmNADMf+XPUIfBu+fKwKvsb
	 oNL6359h+R5vQvAv7U8skDySmmbBHzR9XKWY+zafNQjbmC0YtCGUam9ospe4RncmEvJu0
	 GiybcS+U1vSWYg9N6wSJAYMaE4e6y6ucp34JNDgwuiU5ZGzAxFSzbEQqciIkDKyzs8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109923;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8ynGKif5yLP2fsoqL4pphxH23/60zOPNclXihEZI+38=;
	b=anPOI2z0fIpq82SGYdJxkExeX0aGZyXvzJIxh0qwb3SlZhO62sEK8VvwOhgKsBlYvVDE
	 3gkFyouk8te/Wkyyuc1SJiuj+eqLz5zYPuBm566kypsz/+gxCGmtH0Guqrx5kAcSeZjGe
	 /q5iVH5PDMvaRN+ilyLgFmr1q23pP9aPDw1lhX+vqcGfQn7mwTGB/H/2LPSjrXqcnrqXz
	 ScN3RXuiJQkGAOTsK9Z1LKsolOinQ995JxPXk3nssKWFA/8oCqhlFBhz7ZyMXjljSB6gX
	 kzgjwej6IO+NJi5MeNGD4N68b6vRa3DVO2/P4Am+Z1bXFiTvxlxVMCubYYmOAHSaaYg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109923;
	bh=8ynGKif5yLP2fsoqL4pphxH23/60zOPNclXihEZI+38=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=AUOMroAEQE940PzjRd0ZtmSMRdmg+1zAdC49ljboo624nqGyDqacFG5nbE64auiNq
	 JqZYGw7MiChJQOrABS4w1zf9qphTdcsAmV/Ng6cTp1wnQ21ilGM17FDbXRv72pVwCQ
	 wJReQv6BgIFaOG6RUmDnnOOKv2TgcKTBiSKT4bZAOXUb+9UaXyuJACQVuk48WW0uem
	 +eCT44DX6mGCTAe3c7Fp1lzqMApxn9+D3MCYggpDgKmCLBd54f5wz7eaZe+rR8iLyk
	 5i2WCKYepbCIET3Gj9eVst1rgt3DqKQ2CMLGri47BEIFCwb2RJ/lefC16lJxAjXolZ
	 /sHWjnPlcfOxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A666F81151;
	Thu, 24 Dec 2026 10:58:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A89BB330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A5411405B8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9TC_bVNjKgCi for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 755C2405CC
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 755C2405CC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:38 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bdb7bf1054so19226425e9.1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109917; x=1798714717;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MATDCfWyQawRPnRykS8ZUUlSZogrsG/C7Kz9mihtS7o=;
 b=j90SIWJFoOMQfWBtFC7KBTORbnIkxvN7saIWACNTEkvDXF1Jm3324FBwgT6BVO3A0S
 bl5PmpcobHVT0M+ZOBUFo9gxEbbFeGDoPs7FtYStW3xOsuwJrKkT4cfwBvJq60raEl+Y
 hYSN/FZ6xwZkC1UdFIuZPCmgBA1ZVt+LEhEkw34IhTD8HGvzrENgFoS5hd6mSDrKV+Wr
 jTwh3sA61ES2snf5K2ElOUcOCfUn8Yp0+a0ZsfPfs15vOeF371V1+vvw0sQ7+9i8qXGS
 hCirBUeBBONfVnvueTBz5agw+GszYqVL4C/8g6hKt3f4kaArjlm2N0lnSD5I9bQtP0Z9
 jgTg==
X-Gm-Message-State: AB4q+uFa+8SRR0j9i1Jm53wUrWY9DSIeFTiHLJ9PC4wB8Pdbrwi2/RbL
 gBauQTa13WLCJJ1nJOVdlcVEtZiFYlC4ngWCNmJfUWYDlYdXiRjigwQNEaIQpB0C37ABfYhQQSV
 Z6Pd+i6U=
X-Gm-Gg: AZFdTZepcPYaq3Zd+jiZAzYax9RCi2uy0OVD2FKEyNkLuPeH/1btrUOcaB38eBHkPQX
 qQ4lWNyHRvj+mAqrZwDdCcidqT9Es6JuDv9xOANPevoOHKQpl/gB9bXsNPbaRJOG+VSgXhwFurw
 fK4OTd5g+aFr0Hx6boFhTXa/qEjnKKtv5HiFBsKXmzvAX3erx2LBpLghljEwCIxYLFTPBmg2cw3
 MnoU2GxAwifkI1WBi7XlfniRTGx15rOqBW50hpYqXjdFR2sVOjRt2O8eir6sXaN9WD2xX/bQruF
 asS3Vp9BUeCmda/3DvQ9ssF7qlKHx3vntFNobYdEF/vvbgHMQIQ7CLoEBqjiofBj+eEU8YAZAa2
 qbLxSI0Nc4H39eLVs57bYvB2d4Q/in+wNZzB8nWTyN/JbeR6UQrB53v0T2lE1sMG4QCgByL5U9z
 jYroQ4XAR71JFysOuSt17Y6QtWkxLmWlPE7rnwbHCigMr063BLrnQzQ01/uMD4T/IEJYdaBWRXL
 OVLAcOUMb+URgWEYbgm8kqC5kfEAQunEUPJDMK1t8qLQOULOQ1WzI+lmJTvvfUoE7hwKoCKMEsK
 LqgrR9qkoCHKuBDoNjzHhkmOZTvUf8/dF7C/7ycY9in8CZj1xDMG
X-Received: by 2002:a05:600c:4e4b:b0:4bd:d4b0:93f2 with SMTP id
 5b1f17b1804b1-4bdd4b0941bmr126684395e9.16.1798109917207; 
 Thu, 24 Dec 2026 02:58:37 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f8c51sm440224655e9.6.2026.12.24.02.58.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:36 -0800 (PST)
To: buildroot@buildroot.org,
	Marcus Hoffmann <buildroot@bubu1.eu>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:34 +0100
Message-ID: <20261224105835.688266-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215011725.1103714-1-buildroot@bubu1.eu>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/libtomcrypt: backport fix for
 CVE-2026-146431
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
> Backport recent patch from libtomcrypt to fix CVE-2026-146431[1]
> in dropbear when linked against external libtomcrypt.
> 
> The patch is adapted to the 1.18.2 API, where the functions/ macros are not
> prefixed with ltc_.
> 
> Upstream commit:
> https://github.com/libtom/libtomcrypt/commit/e019291702c064459ee8cbff57fab2098f7f518c
> 
> [1] https://github.com/advisories/GHSA-9q88-gf34-vpp5
> 
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

Applied to 2025.02.x, 2026.11.x. Thanks

> ---
>  ...0002-fix-CVE-2026-146431-timing-leak.patch | 72 +++++++++++++++++++
>  1 file changed, 72 insertions(+)
>  create mode 100644 package/libtomcrypt/0002-fix-CVE-2026-146431-timing-leak.patch
> 
> diff --git a/package/libtomcrypt/0002-fix-CVE-2026-146431-timing-leak.patch b/package/libtomcrypt/0002-fix-CVE-2026-146431-timing-leak.patch
> new file mode 100644
> index 0000000000..37a6eb2f5c
> --- /dev/null
> +++ b/package/libtomcrypt/0002-fix-CVE-2026-146431-timing-leak.patch
> @@ -0,0 +1,72 @@
> +From e019291702c064459ee8cbff57fab2098f7f518c Mon Sep 17 00:00:00 2001
> +From: Matt Johnston <matt@ucc.asn.au>
> +Date: Sun, 6 Dec 2026 22:04:06 +0800
> +Subject: [PATCH] Avoid timing leakage in ltc_ecc_mulmod_timing
> +MIME-Version: 1.0
> +Content-Type: text/plain; charset=UTF-8
> +Content-Transfer-Encoding: 8bit
> +
> +When upper digits in the scalar are all zero, the digit was skipped.
> +That leads to a significant timing difference.
> +
> +Instead use the modulus size, which will apply fake operations for
> +those upper bits.
> +
> +Reported by Lukas Gerlach
> +
> +Dropbear's exposure:
> +Tracked as CVE-2026-146431
> +
> +The ecc generation function ecc_make_key_ex() is not constant time. The
> +difference is around 200us on a modern desktop CPU, enough to be
> +observable over the internet. This exposes some bits of the
> +per-signature ephemeral key. With repeated signatures this difference
> +can expose the long term ECDSA key [1].
> +
> +ecc_make_key_ex calling ltc_ecc_mulmod_timing.c ltc_ecc_mulmod() skips
> +calculation for upper limbs that are all zero. That results in the
> +timing difference. For different curves, the rough number of signatures
> +expected to extract the private key under ideal timing measurement:
> +
> +Curve   Arch    Top bits (b)  Min (B/b)  Practical   Expected handshakes
> +P-256   64-bit  16            16         ~20-30      ~1.3M-2.0M
> +P-256   32-bit   4            64         ~80-100     ~1300-2000
> +P-384   64-bit  24            16         ~20-25      ~335M-420M
> +P-384   32-bit  20            20         ~25-30      ~26M-31M
> +P-521   64-bit  41            13         ~15-20      ~3e13
> +P-521   32-bit  17            31         ~38-45      ~5M-6M
> +(values thanks to Lukas)
> +
> +Calculating those values:
> +- On 64-bit systems (60-bit limbs), a P-256 nonce uses 5 limbs. When the
> +top 16 (=256-60*4) bits are zero a limb is skipped. That happens in 1
> +out of 65,536 signatures. A lattice attack needs roughly 20-30 short nonces.
> +
> +[1] https://www.nccgroup.com/media/ggzhaovd/_rohnp-return-of-the-hidden-number-problem.pdf
> +
> +CVE: CVE-2026-146431
> +Upstream: https://github.com/libtom/libtomcrypt/commit/e019291702c064459ee8cbff57fab2098f7f518c
> +Signed-off-by: Steffen Jaeckel <s@jaeckel.eu>
> +
> +[Marcus: backport to 1.18.2]
> +Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
> +---
> + src/pk/ecc/ltc_ecc_mulmod_timing.c | 3 ++-
> + 1 file changed, 2 insertions(+), 1 deletion(-)
> +
> +diff --git a/src/pk/ecc/ltc_ecc_mulmod_timing.c b/src/pk/ecc/ltc_ecc_mulmod_timing.c
> +--- a/src/pk/ecc/ltc_ecc_mulmod_timing.c
> ++++ b/src/pk/ecc/ltc_ecc_mulmod_timing.c
> +@@ -95,7 +95,8 @@
> +    mode   = 0;
> +    bitcnt = 1;
> +    buf    = 0;
> +-   digidx = mp_get_digit_count(k) - 1;
> ++   /* The order (size limit for k) is at most one bit larger than the modulus, by Hasse's theorem */
> ++   digidx = (mp_count_bits(modulus) + 1) / MP_DIGIT_BIT;
> + 
> +    /* perform ops */
> +    for (;;) {
> +-- 
> +2.43.0
> +
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
