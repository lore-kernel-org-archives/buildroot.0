Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 252E6606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Zx3QwBaj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0491A81174;
	Thu, 24 Dec 2026 10:58:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5R7EHu-FURIE; Thu, 24 Dec 2026 10:58:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2B02781005
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109933;
	b=Lbh7Na95NhJWUz2Pd2ZmlFz0XeAbQkKt7MeJqwTDFXdzNZswqNN55V63GzCntKpmS7oe
	 +rZ6huuWEWpgam0VU/XVB4eQu6rOGzI0pq5T9uCoVpn2uHLb8I4R1wicOZgAN5/e1oDk7
	 wyPa21j8uL7xKy3e2h6b52jtulINPAq1nvl/RzyCaeb2TZ8BLYyzFmzAK1YfWwItBjfZt
	 qJSMc+TSM1264q4PUpHdOaP0D+Sg/wvoHnqP6Hf81fAwBArO9mCRNnhUunt8nb08tDi9r
	 PgeBLcc1zjEJdkICVg0G1/rBR7QZ42jTrjkEjjZlBkRwIUtoCT89B8AmaHJyn8iX1CA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109933;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lCnQ/dL3HGnUsLQU/5uDJRShlIMhRlOe88B+xlzyiaU=;
	b=ejJXMcOavnGT3BvHJinwQYlCe6IA1SXG3SjvZWGad9r7wSv47f9DRjsSTbMYAAl5+Uhf
	 cQBf+sLEo5LYfFkFeelh3UbfLrjbx4epD/DOYTOeYvZXTZf+Nafk7dO5IuZagsh3gOxrD
	 XU4H22CnvYJSbjBkM0vwU9U+hNJmYUUecPTnyG/Rhv2GqvGid0M+RVSqipvFFhpX9U5BX
	 MBijkCd01ilPi8VFnoY5eGRxXlH2a6irQAW+qDKTpgH/wQLz4wmI63juWlI0e7OqSsS7q
	 lamvkWEMxDRLaZrKQPhCGRZWgpt9sYR5Y+Kn65rCfRGxwLXewR6VZvgP3RaTCKr/aoA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109933;
	bh=lCnQ/dL3HGnUsLQU/5uDJRShlIMhRlOe88B+xlzyiaU=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Zx3QwBaj85wDMaWBgHsbTwJFe1JsdeEkuxcMZWvwTd1DN900uIVcJpJZHHfw645s4
	 r1SgYm2uIKkNua1crB++sAv6Z2i1TLzgxbKyWL3ji1p28aYAqa6X7OIE+44pPzWVv1
	 u2hkZqlpx0XdS8Ssf2DGVU7CtWgLNSAjpZSqfxFQ0g8hIrijFlXy0hQRtfRdxE+uyS
	 TODoeEW2v4y6fANrt59s/0knNHUPoxrmc7GDCiMBwb1Hpoun2vWYvc4b12LydWD/0u
	 870dpHGcoxlYH/d0R2Akx0ha+dePIezraUBsU4uRCpZuJS7TDuQJNfYcasTXICubzN
	 kHzY7BUdaJPxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2B02781005;
	Thu, 24 Dec 2026 10:58:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 83D98D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6A3E840CF7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id neEP-_YpQF7d for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5CB2540BEB
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5CB2540BEB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:47 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso20521375e9.1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109926; x=1798714726;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z7uGj1n568DpDU0li/XGqnPiHrrSNspFhxx0YSXWPIg=;
 b=PyjcqseggWmUlxRKsGE9q8HSQC8RH6rylEOrhhicmJnDjOGBmlx3PhSYOb8TSartAp
 z6HySG1zXR3EHRZ4gIkaUOiBkNMvNk482xua8w0czvHFN8DO0XVgRdPZIy6y5rc4varV
 Y+hBWjF06XWUkcR0RZiv4T0qBt53bdZyzSmnEWuJNUZ8OSvjIYHvQT6/4qloQziqBfVj
 OgzYeCLaupaDqRm10NmLO6nrhFz+Bt7dq96H3o3ii81IW3L5CQoZ6SjMxorLefT1g8nZ
 LcPL04Wb1dEb80RYJgI+E6C1Nrt5kvheFFtey2scT472wp/GP+l+jASNm8KkYxtewkjd
 AGBQ==
X-Gm-Message-State: AB4q+uHUTAcIo9skZFuAdIPkKgC2Ygdq72xdAzFR6Wg4ZYzbZ1siLawn
 k9IPAdZMheWn8miH9B5cx0qDMfsVIQwC1QfdyMkL2BaAemPzi3P/LJO83K1Q+3UCL98u0yzzGlD
 RPBf32PM=
X-Gm-Gg: AZFdTZe1gy/TTQW0MTpkTSBoGgUISAsG7T4BpGTvwOgG4bkegDrT+eK5fH1hrlxWBTw
 TIE0iGmstzZJjSuS0vpmgaCgwJkXxzlDS1ypXfmMNpVs/HBKt3/x+VUgl+2cVibGA0cE8TZmOpA
 rUV2BkbTJ6LRaTknirsZ/I2CbpqnwiEl5CimDzxPE6NyWKVQ341Evi92HM17DFhJvAjZFvK/an8
 So0/RX2LXdPDxznvfjUOILNjufKPwpZUP2rMNYd72yM4vqWJM0pGjZPNN3flcn81qaljmv+/li/
 vku6WLoivv7nA0+ZHLfMz67Qt6eSk9WgXC8Q6d6+15OWC4v4l/sqocqPkwn2qeE45zntlbO1oHW
 kp96uKNrDJYDC60SBvif+GBTnPkK7jX/3QUExmbDTyrNJLrVpkw/gQi+cG7KQZ/rxN43UHu7m+5
 4F9d14aiXfj8OpSG/FJGwoDOxEpIoJHmkNl4hsc0ZqDlTMpqjGor+vgyBMvfwMqU/8sfGhkHjiV
 FpuxUNBDFe726hbt5eJ2JZQtsrzn5nvDmKLxfwjRbbQsVOu/0TdtfojF2v/h67UFT/QjQlpcsxB
 BrHsNiskZIfKgVuNLWh7Gf2B6482lJBB7Q+5n4VxWunAYYaqirBi
X-Received: by 2002:a05:600c:3b82:b0:4bd:d2be:c872 with SMTP id
 5b1f17b1804b1-4bdd2becc36mr146057335e9.0.1798109926187; 
 Thu, 24 Dec 2026 02:58:46 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1379f6f89sm13933589f8f.52.2026.12.24.02.58.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:45 -0800 (PST)
To: buildroot@buildroot.org,
	Michael Nosthoff <buildroot@heine.tech>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:43 +0100
Message-ID: <20261224105845.688778-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215155757.737658-2-buildroot@heine.tech>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2/6] package/boost: drop Test dependency on
 Timer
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Since 1.70.0 Boost.Test no longer builds or links the compiled Timer
> library.
> 
> See:
> https://www.boost.org/releases/1.70.0/
> 
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>

Applied to 2025.02.x, 2026.11.x. Thanks

> ---
>  package/boost/Config.in | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/package/boost/Config.in b/package/boost/Config.in
> index e3ff965253..455fef4e5b 100644
> --- a/package/boost/Config.in
> +++ b/package/boost/Config.in
> @@ -345,7 +345,6 @@ config BR2_PACKAGE_BOOST_SYSTEM
>  config BR2_PACKAGE_BOOST_TEST
>  	bool "boost-test"
>  	depends on BR2_USE_MMU # fork()
> -	select BR2_PACKAGE_BOOST_TIMER
>  	help
>  	  Support for simple program testing, full unit testing, and for
>  	  program execution monitoring.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
