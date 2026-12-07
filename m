Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 149BB606A31D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 16:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kfKZ9y6i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImNkWBkJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D70E6406E8;
	Mon,  7 Dec 2026 16:06:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jM4FZaS2W5wy; Mon,  7 Dec 2026 16:06:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0ED6640692
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796659585;
	b=ENfEJ5Wt72t0yfK79zdEKaejPAoj45h/1ss7QX6KGI9W6ZbOdmtZbV0UMfdbcLuiX/wm
	 V5j/wRScFZ59+lIFdj0w1BtZribSPf8lVdUHQx1y0DYF6175Z1HExVIhEq7AXywRtbe8l
	 jGeTl1SSNN4sSJvCj6LyWJt1zvjphaA6Hko/IvSLuWscpJroEGIDSul4vyZIdKL/i87ET
	 tpJR7cs9O2J45WvvhgV0s8EYW7W91M2ajkThojDvh1ePjGcFFk161e7EIoh5M8bDGD+lK
	 QJFXPhF3WhCnSStvnzVVKvPQ08jTO3a+TJVC59789ETGUItLkisVNC22Mp+uDVYBhCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659585;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=pioSxgZHR0T/M0mvMb9VikyN9DIQ+HzyRi8VG2FPSlc=;
	b=W3iq+d67gGH7pG246T2Izp3KQCJ3MkBHhlWQRvLXZ13qoQfKxXYpRRLNSM56P8qB9AQx
	 CFKgPXoKJbfU9Geid11/iQyO1OEU753q4KDjl6GTHNNigyNCRrljPg5RoEFO2JzSy4q1n
	 dvVVThAfa09PScVwzGfzSZZiR6SERIXxxGRlTpPJih2M5o1ujSj6yMaU7CHxZZ26zKDQh
	 sKcKN9xTB5k3/CAvj8IxsR6/+KXPgGEP10NZPWGwi+I13JZ5moimYPW3Loh/w95Ia0ynZ
	 oNR+DkurotV3DvXakVzEeA237wLQXtKVouOO4uii+dIPQz/ak0hEweOpbegF1RunAyg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796659585;
	bh=pioSxgZHR0T/M0mvMb9VikyN9DIQ+HzyRi8VG2FPSlc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kfKZ9y6iYLIpKfw8V8tn+HgcxnbwnrfxidBSkX9cdIQgG9pk3SctUvr5AhLpJX3+/
	 8fiphGDnrbdSibME/TovAbT5dAXdXpXC5JkBAiSbT6Y7Tnmw3gdjK2EzqHcHKCTqPp
	 5M8rjtpSXv6wGojCMNCYL5yT9fl5XRoYSkaP/WwccLRkKk9JT6g+ij3yDRdA2yKrug
	 v4+UpmKe+VAT8mUGQtqjEbNu+V4uBG0c6YqXtkxtga/cXvFZoKz6aR4QomleyTidhi
	 KfkruFBeeViEgvuXajqJEI6nKd5TAmQpB55Q3f+St8mtPGLGf30qJvMqN7MuRowoBO
	 mdD8CqXxURmDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0ED6640692;
	Mon,  7 Dec 2026 16:06:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C0A26B6C
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 16:06:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9D4B7400B5
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 16:06:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PSUsZL_JO0sE for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 16:06:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8DDE340085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ImNkWBkJ
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8DDE340085
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 16:06:22 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so25195215e9.0
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 08:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796659580; x=1797264380; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HB8tVUjPmUKeH28VsJAS1oGg2DeKZC4uMOAmK3HG9sM=;
 b=ImNkWBkJ5KIr9clu1jzGz/g7+p2DKr2ve3BV1eZZi5uHhm3q2G/2uGe5yizcYoUSFA
 eBA1TcZllOiFJFXYyjoCfxqCid2t+lStSlh22NaWENsjYLAL6fi/m/OSmS9WYndd6zWb
 egDwCk+HB1cZNsv1qUxxSUb30X+LIgkoYN9/pTMAhT0K2jT0zkZso4qoFbefNVpjjABo
 93YY6sJhyxXX43lB8wtqnhQZFZdM1PDy5fAHwQHn4YUr8b1fyHeUVlWNR+lYy/LfHn6t
 M+AaVbcK7oTxU1szaRDRNYbduH/Vte/jGWuAgTzRwlmWo1N8zYypsSmjkpQLSVudtCjM
 kWxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796659580; x=1797264380;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HB8tVUjPmUKeH28VsJAS1oGg2DeKZC4uMOAmK3HG9sM=;
 b=j4yRSXi92IEsws+IhPsMkXKJlgEv4meBc8I218/x4TcfLS+6xWn7lqSEXGrDuKra1Z
 42ONsf8kKOUO7YGyhyRFwGVUg/tnVpVbRPEKjNCFSPPKxdE/I4IW7DJMAfM6oGBM/7YO
 CnUt5BV6Pm6+FDj2eWIxBZt95UnN5ZaNQVdDEVAMxDmrfnEUwymUiLExpCFFVNSg4yIo
 FvS5j6aOj/XdQlPU5wB7Eg2kkGfEfVLp3E7WytcoW4yAkdn/glvlcs3uT3/yhTRNLCLp
 7Fn5ruZvi3RAQs4nlTAlFCWee35zg496RsyTaNxzt/KW7gaQPG+7gUJAzprDYJl1F6ew
 19hA==
X-Gm-Message-State: APuU4Z+kOk15+leB3WI9JUadsnIfFXb+iU1pi5UMenHQ+onWhUIyHORF
 BnhdGWEtHxlZPQXmTPq0AuRmYm6KxaiyD9R3p1NJpQdxoYULCSDH9ysECf+e5VE/
X-Gm-Gg: AZFdTZcPXDgm8A/tnBvHtmuzLVBkHNo9XmwXctWrCCkOI4c4Dlqa+sLfFypQ0Eb9ymz
 mvEfyQbcL/aLn9jAbo9XmPOEsG9U1JbHrg0/jeLJRwF9MgOAymQykl7HhtwXUSPA6NXn9K5iSoO
 inU4zFBWhV/vbNEIcekQA2kMkQfS4efMJWoc4eT2x3Cbzfy4jXiKJZVHFaffKp9+RKl2hk4vvn1
 88yjdhdE8rIXfsnb2DTptYq8jZoTYT588bUChO7uYBBj3FxoMcYGEj5kcwCBjUkVTFz3+SgyCyb
 EPXR7bs7dOZ7Q315VMomGQV7NSVxFTzjtPGcbKF2axlYTIzSilsiyqz7BC8C+0NLICqhJ9xggbb
 rkPe8k7E6C1AGTuIMM3xMe9phThC/2GZGFbdgrlZXa0WPsYsUsaCFuqkSEIiMZkQ5mhOibKcWKZ
 wI7+6SgWiLwKC5+PUI3xvCOobH207Kpd2kipj1ELqywod9plO9TYFfIcaTbcIh3jA+qvO0Blogp
 DnNJ9jHJw3f/dgEOj1PTmlE0iezkCH0+epqyfwtYPKONngDHsFf6TMNiRY9UBS87eGa4ielZG1Z
 iIB1zK5dzF8tXVuoeaEco4UMwx70N+cDyO+o3qKpiYiqocNZqcg=
X-Received: by 2002:a05:600d:650f:10b0:4bb:a5e1:720a with SMTP id
 5b1f17b1804b1-4bbeb8cf978mr151476215e9.15.1796659580294; 
 Mon, 07 Dec 2026 08:06:20 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm687189425e9.11.2026.12.07.08.06.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:06:19 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Jean-Paul Etienne <fractalclone@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Mon,  7 Dec 2026 17:06:18 +0100
Message-ID: <20261207160618.3473402-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rock-pi-4b-v3-1-56f513fdfec6@gmail.com>
References: <20261206-rock-pi-4b-v3-0-56f513fdfec6@gmail.com>
 <20261206-rock-pi-4b-v3-1-56f513fdfec6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3 1/3] package/rockchip-rkdeveloptool: new
 host package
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jean-Paul,

I need this package for the Luckfox Pico Mini boards (RV1103), to
flash their SPI NAND. I will send that series on top of yours, so I
had a close look at this patch. A few remarks below.

On 06/12/26 22:17, Jean-Paul Etienne wrote:
> rkdeveloptool is an open-source command-line tool
> used to communicate with Rockchip devices over USB
> for flashing firmware, reading and writing flash storage
> and debugging.
>
> Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>

[...]

> +N:	Jean-Paul Etienne <fractalclone@gmail.com>
> +F:	package/rockchip-rkdeveloptool

Please add the trailing slash: package/rockchip-rkdeveloptool/

[...]

> +config BR2_PACKAGE_HOST_ROCKCHIP_RKDEVELOPTOOL
> +	bool "host rockchip-rkdeveloptool"

host-libusb needs host gcc >= 4.9. The other host tools using it
(dfu-util, sunxi-tools, uuu, ...) have this:

	depends on BR2_HOST_GCC_AT_LEAST_4_9 # host-libusb

and a comment for the !BR2_HOST_GCC_AT_LEAST_4_9 case:

comment "host rockchip-rkdeveloptool needs a toolchain w/ host gcc >= 4.9"
	depends on !BR2_HOST_GCC_AT_LEAST_4_9

> +	help
> +	  This package contains the Command-line utility used to
> +	  communicate with Rockchip devices over USB for
> +	  flashing firmware, reading and writing flash storage,
> +	  and debugging.

Nit: describe the tool, not the package, e.g. "Command-line tool to
communicate with Rockchip devices over USB ...".

[...]

> +ROCKCHIP_RKDEVELOPTOOL_SITE = https://github.com/rockchip-linux/rkdeveloptool.git
> +ROCKCHIP_RKDEVELOPTOOL_SITE_METHOD = git

The sources are on GitHub, so please use the github helper:

ROCKCHIP_RKDEVELOPTOOL_SITE = $(call github,rockchip-linux,rkdeveloptool,$(ROCKCHIP_RKDEVELOPTOOL_VERSION))

The tarball name in the hash file changes too.

> +ROCKCHIP_RKDEVELOPTOOL_LICENSE = GPL-2.0

The sources carry "SPDX-License-Identifier: GPL-2.0+", so this
should be GPL-2.0+.

> +HOST_ROCKCHIP_RKDEVELOPTOOL_AUTORECONF = YES

Please add a short comment on why: the repository has no configure
script.

Changes Requested: https://patchwork.buildroot.org/project/buildroot/patch/20261206-rock-pi-4b-v3-1-56f513fdfec6@gmail.com/
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
