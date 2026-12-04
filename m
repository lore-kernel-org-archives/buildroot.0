Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DEE606A334
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pe1kv/KX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8E4CA61C6B;
	Fri,  4 Dec 2026 13:03:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lNrOM498PBuo; Fri,  4 Dec 2026 13:03:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9EECF61C1A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389437;
	b=MqtRrsLKKNIxYqJ4/5eCqseDZbDlvVmcjW5nxRtU9fGvHZ8vwPEybsjVNvRgIpxhOYCx
	 OZJsrxAdOYk7trax/1DCnBjZ+b73ogAZo3QLb7e3RxOYOo52jDuuJOZrys9oHGDY5XgeP
	 wT3iz/xSbaZjSakekpMOMTme8q8CE8WNGj6EpuTxnR4yKMWdhFqKFjARhykqWJp3Ug9DU
	 C34o7YWB2wvKiUij/bJZi3GCPmDiKKSgsV0dzI9Pw3oIFjHcEa9tQSUjtMxltrz30qaPp
	 uI88xHkfcIAlTHeN8LcpLOF6uYjPhNABUqqnN8byzcHPwIPaXDESl/w36TANrkNOHrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389437;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=d29VRw+YM3wl5j9qrJS8rfL4/TocmANIs0Sy5Vi9Udk=;
	b=I1HtSNtkU0g5hcVVhJCx/e9o6OLgiI8k001LA/3jD54AC2Uf77aT0zXbmNlE1OGqcEmZ
	 sMOBeum+il/DqcXnqcB18aYqd5/5r0PFYUa7PIF0Kf39skj5bllgHoSQowtSb+CExzFKe
	 NdOQnLYHJpBfmdxe4oPFiuuqWvHKBSmlumgeKngGjVHSJGK7Ie8MzOXCFu/CZZUZw738K
	 la9L8t36PxmmzBNErpk+7lvMc9KUJRbqP/366dvUGQrCGmkHWhyT26h6yHQctDHHr3RQA
	 9hZ3dyWzQ+NuBfx2HVc152EmUtORskRIb3i8FxdNwSBEc9T1NlgWD9sZen8lcsaTKOQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389437;
	bh=d29VRw+YM3wl5j9qrJS8rfL4/TocmANIs0Sy5Vi9Udk=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=pe1kv/KXkeIaAumSNAR3ZyIXENUAOHZeDZ7uOias6VoudCcX2iHmcxlqSXcPXZ6s5
	 nqX7VyuOuKotRxlAIQPAgqMX8PUbN6On8dOZP7Iyee6UfEbhOCgZc26Ryvq7EzBhZm
	 /fFaJNUiEuVO3is+712u5jjE4sam9Dqzw/TS3CkWAvtC6TGZ+2OUAzzfbFZjSledOQ
	 uPk4Qn+TxhDSfcJlzIQ4bJtC2lXwW1hQ2GwoCiK9AcVpsIELV04+Te6S0mHFflZ0KD
	 uTwP9TfU8vl/Z09dY2v6Ti+MG8tejfDOal8W3hwhwoeRz+SyjII7i/Bds5EnA3Re2+
	 Mpmm80azosFgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9EECF61C1A;
	Fri,  4 Dec 2026 13:03:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A855AE0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A5E1A40EAB
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VhAEqzznAZ4l for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 957DB40E92
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 957DB40E92
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:52 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso488921f8f.2
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389431; x=1796994231;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cWutPOpx6h02pmwAOmvIhCw0AvF9V9Onbtf+Oq1x0wA=;
 b=wxJ6sQ7B+tdPROZSxExyAiJ6AwF+05ivkuTueOEsqRQIYDq2tDTfWuHUCObgD6Fkbj
 jsqQtckNUjIURsXlVlak2aKBqONrthdwjom0NaAHa0hKd/MQA0d9v6Siojqlgxl1PUrq
 GM+4ZwVTtgb0fF4u++Ax4kIkjwgpkIMQIwgRRdwpgcGYWxNhinTMxipfpo8FMqJIJdHv
 il8iCIqjyjCW2+SShSmOiygOh7GrUtCUhO1BH7FMlNU/UkW7AnHjLaOhv0++KaS2XPWt
 pbTSRaAAWw7/5ZPji8+hlvPqltYvkQk5xqOKENbgKrOjKQk3VKhlffn2sbIEYd/D2Fi/
 1lxA==
X-Gm-Message-State: APuU4Z9L56vANQOSF69JsSHmzSV3W7rWxK7JSMWdjIXQkDOHaK6Ofm/J
 GqPL/EMMZVJpv41u7cBwoA7y/3YKkggWAXty5eJJeKIRabNETHSWA9TGaY4qQb5X6vhyGDXAo8b
 Ee+xNmOg=
X-Gm-Gg: AZFdTZcCveIIGdUsF1W+io5jrXFZ9vmWpTvMmVxxSA1QRangch8OXdm+Wh7/meZYO/+
 zG4XgCbGf+rPOYr4+daEgIlL3iZdn3kYLNDVK3zEsk4pVPPIh0Btlv2Xj2WI6vk1WxQupaU86Qc
 UVGcnxQ3ZgpL1vHC8S97KpiUAI/wgCIM7j0/BAKxSW7SZyunfSP1JrbyajUuaOTcVRILXI9Lxz1
 58hNA0xME3oZ43RbvcRHVCsZ8nBifOY0Dm0W8LDCTMYzXPgUtLXUB/4Th5uc00yGbhYFXXbP/F9
 uurks/Nv/gcbAI9Wiw3VW8SMkNZnlwitzEzsbUSk51VZilh6bbDZ9XePOPRUaKRv7Nk2tLMlyiC
 DGwlTwss2wRP+aBXGEaer+Y222TsXa++SN/zieVl5YOJYcC87vqyjlQuL6liorcNMzMg2yrFvwz
 NAsMjr6HiY8nOmERMr/4G3J0ZIJAdiwT6s91kwPJkXOhnYfzqm980a6LDPGhgVYw0hrRARNFl5g
 pE5vswSMH0DQD2ezYxtkd7n6htTJ4F/6D299s1+vMMWC/GKSo2ijUCy6KNZ/IifjLHQkInLLePr
 OGuZIPvkI+6OiNTumaW66Sz3+L9/1wP0nuxZHsk0oTxHFuI2VyZZ
X-Received: by 2002:a05:600c:a113:b0:4bb:d8f0:2090 with SMTP id
 5b1f17b1804b1-4bbeb8cddf8mr30460875e9.16.1796389430924; 
 Fri, 04 Dec 2026 05:03:50 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea29f9fesm50065795e9.10.2026.12.04.05.03.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:50 -0800 (PST)
To: buildroot@buildroot.org,
	Bernd Kuhls <bernd@kuhls.net>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:47 +0100
Message-ID: <20261204130349.1526708-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127164638.3676415-1-bernd@kuhls.net>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/exim: security bump version to
 4.100.2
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
> https://lists.exim.org/lurker/message/20261125.130455.f06c6601.en.html
> 
> Fixes GCVE-25-2026-11-82-1.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
> Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
> Gitlab pipelines passed:
> https://gitlab.com/bkuhls/buildroot/-/commits/ed53e148cdd81f39e9cd2b4b10d3b45d50f6d92c
> 
>  package/exim/exim.hash | 4 ++--
>  package/exim/exim.mk   | 2 +-
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/package/exim/exim.hash b/package/exim/exim.hash
> index 49036ecb1e..bff206a903 100644
> --- a/package/exim/exim.hash
> +++ b/package/exim/exim.hash
> @@ -1,6 +1,6 @@
>  # From https://ftp.exim.org/pub/exim/exim4/00-sha256sums.txt
> -sha256  e9fb41f6724a5b136d64c9d19dbc5f26494af879a3e7e3190f91639eaa79fa0d  exim-4.100.1.tar.xz
> +sha256  04c9958bf15e7e3d518fb55f8b343cba4789447212bc699a9be2b1d11c1016f6  exim-4.100.2.tar.xz
>  # From https://ftp.exim.org/pub/exim/exim4/00-sha512sums.txt
> -sha512  42b7d59bca187e0e8b3cd85d97ff40fe8de9d807fb12ce38749c30056c92689ce98b09874aec06f1d83fde806fe6193312a98681b56c8baff1acfcf91244bbab  exim-4.100.1.tar.xz
> +sha512  2c51c952dc873497bc33387299d016da5f46a504374426cff1ce3a79975bd8e2036d2ba800f8fa1cf619ebe242deed33c6b10a4a7ec2fc502d748703d9820de6  exim-4.100.2.tar.xz
>  # Locally calculated
>  sha256  edaef632cbb643e4e7a221717a6c441a4c1a7c918e6e4d56debc3d8739b233f6  LICENCE
> diff --git a/package/exim/exim.mk b/package/exim/exim.mk
> index c52428a800..b8f1698a74 100644
> --- a/package/exim/exim.mk
> +++ b/package/exim/exim.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -EXIM_VERSION = 4.100.1
> +EXIM_VERSION = 4.100.2
>  EXIM_SOURCE = exim-$(EXIM_VERSION).tar.xz
>  EXIM_SITE = https://ftp.exim.org/pub/exim/exim4
>  EXIM_LICENSE = GPL-2.0+
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
