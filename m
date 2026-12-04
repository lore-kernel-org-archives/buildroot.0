Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467A5606A332
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Mn1QILrc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1F9DD40E9C;
	Fri,  4 Dec 2026 13:03:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GJdeoHMwWJb3; Fri,  4 Dec 2026 13:03:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 599D740E91
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389431;
	b=WEifCbJ74NMT5jmhKl+Sq+DaAN8W0bbAgOxVkTQeZkRs9jt3w1KC5Le7+vFK3qchK+Ix
	 EAZgBz9d2IwFxzReHT3gWGb9rNlNVmFX2IeL3rAJRIJT7wsfVdRTsA+wZ9bg7SvcV5boE
	 bH2uPcHUHW4uu8nRq+15S3F3b30rSiPtFMfQN2QoHKpd2qjQRLf/X2SKP1rhUmn51weIf
	 lN/QrDxAo0pwfZRHC3PS0L4IGQqUpKddVNBVGuebD4Tivhas++oi/wxHuHoma7zvU8b2Q
	 mARzzJel+XrNaLup1qUM3vPyitxE+e1s3U9zjZrSS/ueH8Z9XpktfDJ0T5SYT6FSg2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389431;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=PimMwhhD4ko63K6w3TNbGOh/YXR294nPTQKheoVCdG4=;
	b=DwAH3VG5FyKNdCfro8VcVQl3dLRBJ/Bpv8KFFngcXBX60WLbr9/kSbVW0YhTRFKZ5O5X
	 9reVOgu9btjI3L870coHVjGYrnC6AHQEMihrJteRQ9GwXzk1YuhSVwGswyFK6ys90pIvC
	 LQRZAHWLHnDsSbeiHEtrmUJiz/Z/Au9dqSP9Vp1acR4jaTx3PT+lMrKEPjZQEKz0GlFFs
	 lJy1kLT18JDw2wRP+sjnYXMFYy/H8Gr4o0VQBIe4vaF4s3sOzo5mHMn3YgReVYIGnLyk4
	 ZjUXBJPhdFHpLnN/dSkXWgApBqWZJYQIX0CHJysn/1r/ApE0QHp0zatrUtV+mVaG/jQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389431;
	bh=PimMwhhD4ko63K6w3TNbGOh/YXR294nPTQKheoVCdG4=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Mn1QILrcOG0xfgn/YlyTC1c4lGHwj0pAa06GzY3fmJFmEH3AHlFA5VoMTclP09h1K
	 dWXh+eQN6g7/7bagLIq1gUChBhfo0ojyf4zBXdLEP/F1UkuIPGh7wez7kG1PV889dZ
	 +6DOyk0yQezrfiOTU++wr5NFshFhh/JNwRQ0U2Vuq9kdG/q+K/qlMbUUQrtj8cUE15
	 uAh2KxbIAVSm2gQ6+5LMW0zRCK5uOyE+4m0qF8jc6Goye4NRLViVcC7Aay8QJTroxn
	 dS3WU4V37DJlNt5v1GPXLhpEYz8asKnRECR2s+8h4qarCSmLbULfih6rcx7sKuITXN
	 rEftXilTE0qkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 599D740E91;
	Fri,  4 Dec 2026 13:03:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E743EE0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D9A3F40E91
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FWSzN6fxWk_U for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1428D40E8F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1428D40E8F
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:48 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso752880f8f.3
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389427; x=1796994227;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3H+7D5FkdltYVhNItqqmTWmPvoZewCZnmeqpy2bWL5I=;
 b=s/GxDaE65l4LSdSj3XC3At4XyMEJX2MAVlnH/UG5kUy7PifYcQVBVYMpoJBPafWNln
 T/gcKz+qc9m28VlbYPoiaGDnkagYebQQ4P8GBXXXSCOcxwpi/LkHUw5YIN9lJI2NjsGv
 lOd90D2efWgPb1gI6tDVhULjLU+Jlg9fH6iaJc6hIZSrgOkd1prHIkZ/+M30/42a6oEt
 RDsi6wIJUW1OaEqa2WBkFATlT8QWYebJbAK2vYh924jMx4gfATi5XzsAzzfLYKgamM7d
 b8nPPWxXZ/a5oz5/2PI7NxUwR/8ZU6oXeaJWFPJi+wU6owaTf4taiyXNTplJpnVp1u91
 AyKQ==
X-Gm-Message-State: AB4q+uGDB9t/EKowuiRzqTkGzh35oOH6GHidV2AHZ9TfqGO+HR6iQWt+
 hZO250/kK3UVfjXWzvdKRmSI10+y64aOJx+70UwW36BQlbGQJiSAdy0n21fTV5T39CgTy3MoPGG
 38f4WKk0=
X-Gm-Gg: AZFdTZcw7xxKwn8fhqWLRX9LVwES6lbEwppG+DVPfe6I3gzpvS85VqVE+F28IJqv4Od
 K+zDYDLvqNkaOqpOBnY/7rX8q36xluw9W1No3rD9CJvpn+LQU4zJp8AOkttYGhVY98SkS8lX8Be
 TznZJcUwPby0Vjm4SkZ5K32Rs6Ke9sMbtfSGeLZSgaQs8tswQS8DAZ/iztuenYKF9QSrjxIthbz
 /kf2mPkLfAtMpDy+bIS2S0SrH4Dy639woYdB2Irmp2bXMKpLxnVHO8njufPCZ3jT0pRHIyACsu4
 dZJqBIauf807LpS/y/a/yNIA988evTVUSO8WRe8bCTWO5DxszEm0XNMzBqO+xr1E4haK6VwUbyP
 rDhfxRthP7Dn1s/jmnLuambSKGhP+zrBEcWFue70U5nhe3ovXjqnhKltIgpJuB3YKN0u3pJzyLN
 X9U+ac5M0ttpZXQrRm5jOVhJhI0bXDmOgRG5VQyTEFqTZKSZTVg4GRw2goQxhoUF0SXW1POiX4M
 dKWVihVjFsKmM88V8uMSAudP/uxdFYx7FJStnh/U94DyPmkJ8fVQSqmbXEkY/ChtOfTtzVCu7S/
 jMS6ue+9s0FonVEllaLCOEBbAUO8fCQ=
X-Received: by 2002:adf:ea86:0:b0:48d:f996:1814 with SMTP id
 ffacd0b85a97d-4d1ec81dedfmr3336906f8f.57.1796389427076; 
 Fri, 04 Dec 2026 05:03:47 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17340187dsm5589368f8f.27.2026.12.04.05.03.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:46 -0800 (PST)
To: buildroot@buildroot.org,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:44 +0100
Message-ID: <20261204130345.1526674-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127151133.2261076-2-chakrabortyshubham66@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2/2] DEVELOPERS: add Shubham Chakraborty for
 lsof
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  DEVELOPERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/DEVELOPERS b/DEVELOPERS
> index 59fad7f26b..693171c62c 100644
> --- a/DEVELOPERS
> +++ b/DEVELOPERS
> @@ -3124,6 +3124,7 @@ F:	package/font-awesome/
>  F:	package/htop/
>  F:	package/hyperfine/
>  F:	package/libenca/
> +F:	package/lsof/
>  F:	package/pv/
>  F:	package/screenfetch/
>  F:	package/unrar/
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
