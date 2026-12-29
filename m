Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D55606A695
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 16:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k16yxTx/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0375B6086A;
	Tue, 29 Dec 2026 16:55:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j1shyYwcWHVB; Tue, 29 Dec 2026 16:55:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ECA71607FE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798563330;
	b=qXBtWnPmLEpbIAcv9D09+EYEqSZA3qIWaNsY2kMuBo48wqtMaUSDrwdy282zUwX1NAAB
	 9JzjDpX5CncZK4VtKC8RpyWSniAVPOjLXbYoukXo41gvmrKQapqOieMnieIkAe0EE6ZZx
	 DxBGGfbF1NpN38U8R2wpfh6J0iY1pJMO+NG1sZ0CL6EM0OhNfoUk4r2yTcBafIFfhXhR/
	 hMbkp47lBhwLdU6fPUf1fSmHcJ3SGZW9tNnfnChusPOaLV6hX/59++447+vZmPCZ8t3zC
	 J+KCv9iPwFMqkiear3wlQY94cmobSg6HRW0JhQz0VNRTlKdnIWa1+9g2Cj1UXML8p9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798563330;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ia53IMW1n1PwH8X8NwoM2YPtXkWXBSu0B94kC7hhq7U=;
	b=eDZuKp0MT8CAAtHWgPNVI9+IeSuh7EIxuhuz2pQUaeuQRkZI+wAhcqpSt+CbvP8Wtgai
	 nEe1BqbJaLLwkzuRAPBQxzfPF5pRl0WtlK3eLEfI2PYMXKa/g6kYxpwTxcEtEQQKP9iUe
	 uJN68vrB9pn7ShNhQZ7LFIvblfGmtqlXL74jCbVJzo4h5Wa892HKN4JM8t67+MBl2RoCh
	 NOMCj/280LG5L5BU/oeE2GyqiAyjfDYzN9BfGzpDntJsROGYO8lX0s3B20oK4bj6FH7WE
	 JFpmzuCKBmUAEi7Bwd2QAuwEtw1K5ePsxyALHfd7ica9HEE3zzL5LnrWUwGaW4tRkLw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798563330;
	bh=Ia53IMW1n1PwH8X8NwoM2YPtXkWXBSu0B94kC7hhq7U=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=k16yxTx/gw7iG4BWt0dFGE/ldqXeo7ijXs0asOG/HXM911FDjJ7fG6og2hWMF+iKf
	 FXYCfEJ4a+4nANNdBn7ATIhN4o5QxWBYnypR1NVUyW/2l1xneM1ferF8uNxxpszDJC
	 xm71mgF66+PqIPX4QWlE8Rd6kP1EkbPEJ/GxSizzbGfg+kg5llz5XXpm/xrqz/iRH7
	 22GZhXjjEZTWQD1d/VSMUTQDrF29R4IOPtgEEDyZ9i2iyosWSVDQNpBJvuPnoW34FD
	 7Hf12Y1v5jYD+THXckshBEIwo94K29ZUG5BBEK0AFHXe13xXOvf9uuiQhDu+VkQiO6
	 bNbNqzqpeJbUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ECA71607FE;
	Tue, 29 Dec 2026 16:55:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0BD4C296
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:55:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F199680DA7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:55:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qnQoQQ279mOL for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 16:55:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D36B580D89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D36B580D89
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:55:24 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 750C04E41A58;
 Tue, 29 Dec 2026 16:55:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3A27B60772;
 Tue, 29 Dec 2026 16:55:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A09C61155006D; Tue, 29 Dec 2026 17:55:18 +0100 (CET)
Date: Tue, 29 Dec 2026 17:55:18 +0100
To: Cherniaev Andrei <dungeonlords789@naver.com>
Cc: buildroot@buildroot.org, 
 Vincent =?utf-8?Q?Stehl=C3=A9?= <vincent.stehle@laposte.net>,
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Sven Schnelle <svens@stackframe.org>, Kars de Jong <jongk@linux-m68k.org>
Message-ID: <azPlirRiWbGKZKei@windsurf>
References: <20261229162548.579195-1-dungeonlords789@naver.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229162548.579195-1-dungeonlords789@naver.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] configs/hp_9000: make more clear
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 01:25:48AM +0900, Cherniaev Andrei wrote:

> diff --git a/board/hp/9000/post-image.sh b/board/hp/9000/post-image.sh
> index e489e0bf9e..476f0a2c5a 100755
> --- a/board/hp/9000/post-image.sh
> +++ b/board/hp/9000/post-image.sh
> @@ -1,16 +1,12 @@
> -#!/bin/sh
> -set -eu
> +#!/usr/bin/env bash
> +set -euo pipefail
>  
> -BOARD_DIR="$(dirname "$0")"
> +readonly BOARD_DIR="$(dirname "$0")"
>  
>  # Generate a random 32-bit signature for the disk image and
> -# substitute it in genimage configuration file and palo script.
> -PARTUUID="$("$HOST_DIR"/bin/uuidgen -r |sed 's/-.*//')"
> -
> -sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/genimage.cfg.in" \
> -	> "$BINARIES_DIR/genimage.cfg"
> -
> -sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/palo.sh.in" \
> -	> "$BINARIES_DIR/palo.sh"
> +# substitute it in genimage configuration file and palo script
> +printf -v PARTUUID '0x%08x' "$SRANDOM" # like 0xAABBCCDD

Do we even need this?

bsh/imx8mn-bsh-smm-s2-pro/genimage.cfg has:

partition-uuid = %PARTUUID%

and bsh/imx8mn-bsh-smm-s2-pro/post-build.sh simply does:

bsh/imx8mn-bsh-smm-s2-pro/post-build.sh:sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/extlinux.conf" > "$TARGET_DIR/boot/extlinux/extlinux.conf"
bsh/imx8mn-bsh-smm-s2-pro/post-build.sh:sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/genimage.cfg" > "$BINARIES_DIR/genimage.cfg"

without bothering about adding 0x in front of PARTUUID, so I'd say
PARTUUID is assumed to be an hex value even if it doesn't have a 0x
prefix.

Also, if you can improve a bit the commit title/message, it would be
nice, "make more clear" doesn't mean much. Perhaps just "simplify
PARTUUID handling" or something like this.

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
