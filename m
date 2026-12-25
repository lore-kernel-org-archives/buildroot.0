Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DA6606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 21:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dLhz7iPh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 84092406DF;
	Fri, 25 Dec 2026 21:45:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8aToArb-WOJw; Fri, 25 Dec 2026 21:44:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E28E340574
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798235099;
	b=si/K98qsfNM/qVc3htsxDS11hqE8Ka2I+2EIRFEwsTJ4hTUQLTycSCVdN6O+oZkhvggt
	 hZji8E9iclKDF8/7MqlL6QQkV0VDpbl4eAkrwR074Od60y6WF2CxXSdDUGCqjxfMk3phL
	 wamtontsLMrVevjXJODXnd6ut3Kx84Edj69S/d6hMRuaupcxqpIssAVx8I2bDA2mFyaq6
	 sfdKTCmfvAJPoWHOEreYkjOaFtm9g8hqTNDInWLUe1+XPQOiF9wTzhEPU+he+OaEXuLtT
	 Nm38fQbQy9SgPMBEuI+VftY6nqNMIdhRSd2fN3qE5HH44no4V2KDi1n7Nh7ys1Iyufw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798235099;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=w1fAqwmvYvkidm9bXhMkV9g6QcgS5hzEqk0PmEXA/WE=;
	b=VEMe5blBAt8R2XqIeeSPwV+GIw0KhDFqut9sNzeZDZlnQxANsjOJEMwb2N6CCikkK23y
	 K71ioHHHLu6c6FLFZol19EKP1Vg7JaaJydWbtWqBSpPNN38eDQ/4XV1q/xX+SjzPmkh/I
	 dJgmCWnGQ9yCdOHTtGFEZr2N9YlFi1ianEhm+YycxL4Qhbqy8BZqTzbt5jhxtJptMG2mv
	 AAEbjaaoaCtF9bvYW9SHpQRkpcc/ck8m9Yjgt1WR6bvVumuKzuzDUauFJaLA/8MlwwKKx
	 co4Arh/1b/cKSStiqko0SaX3cwnIBP8fyQJwscwUkXJQU2fnRHptLM2DShKkjfp/S1Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798235099;
	bh=w1fAqwmvYvkidm9bXhMkV9g6QcgS5hzEqk0PmEXA/WE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=dLhz7iPh/ohzokN3f9++OboDDQD+ChfDroKBpPHy1koggqv5o+z6w8xp9f65XxX9q
	 rEJ9kbjxRR98UJo35kbO8C3SGgM2oJlSSERl2bUYMRahedpPqgsy2GX07EM55pRVa1
	 5mknPnafukJzpcwzTCMN2SzbRzfBhYN1ap4SZgeRFjHrMytkaqi6A4u7RAIJS04wRr
	 K/QMKJT5ZP3aE+cAErQJM3Feey1q6d3RZQqCpIdFUeR28yyPLYrXRAUTl09LxQlOJE
	 M2EPLQVlPldnAZisL4Q+qFlg5uBw8LAduHKr1JskQagFI0wVECoDHbjbg4fSQCYQB1
	 xWKvGulj8vW+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E28E340574;
	Fri, 25 Dec 2026 21:44:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 51BA2266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:44:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4357E80D66
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:44:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6LLr348_aCYo for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 21:44:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C6F4380D16
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C6F4380D16
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:44:53 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 6F25E4E41AC2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:44:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2EAE8602EC;
 Fri, 25 Dec 2026 21:44:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9BCFC11550051; Fri, 25 Dec 2026 22:44:49 +0100 (CET)
Date: Fri, 25 Dec 2026 22:44:48 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ay7jOvU9EBpvetTf@windsurf>
References: <20261207151938.3109010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207151938.3109010-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/esp-hosted: add a firmware build
 script
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Mon, Dec 07, 2026 at 04:19:38PM +0100, Angelo Compagnucci wrote:
> The driver works only with the ESP firmware of the same esp-hosted
> version: it checks the firmware version at startup. Espressif
> publishes prebuilt firmware only for releases, and Buildroot
> packages a later commit, so the firmware must be built from it.
> 
> Add build-firmware.sh, which builds the firmware for a given chip
> and host interface (SDIO or SPI):
> - it downloads the esp-hosted-linux source of ESP_HOSTED_VERSION;
> - it runs ESP-IDF in Espressif's docker image, at the version
>   pinned in esp/esp_driver/.env;
> - it runs esp/esp_driver/setup.sh there, then idf.py build;
> - it copies the binaries and the esptool flash arguments to the
>   output directory.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Giulio: you maintain this package, what do you think of this patch?

> diff --git a/package/esp-hosted/Config.in b/package/esp-hosted/Config.in
> index 42e1afa8c5..22cbb8f327 100644
> --- a/package/esp-hosted/Config.in
> +++ b/package/esp-hosted/Config.in
> @@ -12,6 +12,11 @@ config BR2_PACKAGE_ESP_HOSTED
>  	  busses that is selectable. It is compatible with recent Linux
>  	  kernels (>= 5.4).
>  
> +	  The driver works only with the ESP firmware of the same
> +	  esp-hosted version. build-firmware.sh, in the package
> +	  directory, builds it with ESP-IDF in Espressif's docker
> +	  image.
> +
>  if BR2_PACKAGE_ESP_HOSTED
>  
>  choice
> diff --git a/package/esp-hosted/build-firmware.sh b/package/esp-hosted/build-firmware.sh
> new file mode 100755
> index 0000000000..d0e1d382b9
> --- /dev/null
> +++ b/package/esp-hosted/build-firmware.sh
> @@ -0,0 +1,68 @@
> +#!/bin/sh
> +#
> +# Build the ESP-Hosted-NG firmware for an ESP chip, from the
> +# esp-hosted version of this package. The driver works only with the
> +# firmware of its own version.
> +#
> +# It runs ESP-IDF in Espressif's docker image, so it needs docker.
> +#
> +# Usage: build-firmware.sh <chip> <output-dir> [sdio|spi]
> +#   chip: esp32, esp32c6, ... (see esp/esp_driver/network_adapter)
> +#   sdio|spi: the host interface, sdio by default
> +#
> +# Then flash the firmware from <output-dir>:
> +#   esptool.py --chip <chip> write_flash @flash_args

Curious how do you typically flash it from your build machine? Isn't
the ESP chip connected to the SoC on the embedded board? Or do you
typically have a side connection to it that allows your build machine
to connect directly to the ESP chip to reflash its firmware?

Have you considered/checked whether it would be possible for Buildroot
to generate this firmware, instead of having a separate script that
downloads random stuff, runs things in a Docker container, etc. Or
maybe the tooling needed is really too much hassle to package in
Buildroot?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
