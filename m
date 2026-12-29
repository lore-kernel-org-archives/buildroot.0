Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7827D606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 13:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ur58AiZh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BABFE80BA3;
	Tue, 29 Dec 2026 13:59:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4kia2XslsoTi; Tue, 29 Dec 2026 13:59:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C3ABB80B59
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798552749;
	b=BawAqVUBkRb8/MjMn8SpVz/VoZQrYeXFnxhtYOiIp/ZbSwNjhRhrp80LW9HyYoaeL3R7
	 P0IFn8ALS26K8Dfnxn6pZ+kiSQBKnjd1t8obUtCDeWxWyZ9TOs2MrXQK9n2sjhqzGzlJ7
	 PoGEdh9PvgocJi00ENAT0hsACyr+Cc5J2sDZLv9Yf575Xxdf/AnqfcwCq3jaAt17Nlu6H
	 Y5g6Ukn9aP73mu3oQE4Q0ueG0wj90rTWYs2Eaplpgv/ZQaxFFscjcKRjTyZijxj1EFwpV
	 TKr/PqUEARcST8MgD2ObJSJWlhDU77U2yvxtZT9O87uTwhmU/cCDyGPZO2KaN9JWqIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798552749;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+qNeQDZ/MPXQtoSH7HN1ur7INcm4ecYHyizoFidTEsI=;
	b=HZXa7ehEvRrWGOjp6GlPH+xpciT502s3J3grAdDWC9IQlRyZjJMlnSyUQuwFPRirtLSc
	 PxFGuvzuPFbMe1Yhe82F0cvB6j98R7IGwk1m8UNfKDvcPj6V+nkon4Mc6Nc2t9ryc2pGh
	 MawaAf9V3MAeZFydV8nIOUb6ccMpxniUV9qhBMVwhsUqF5EnhijxTBRRzT7r5SDc+duD9
	 yMLB7Z/sY+QjvfABl8PHpxf4OIE0z2gKETvFA+2GfzetGxCwmiGhTCltU4XvGJsNDfKYQ
	 3w+IfSoDxkE9hd30cBOjDjjvViMSON+6Iyus1Bd2/xkab2ncDJkA5Fs72xP5oxGQtPQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798552749;
	bh=+qNeQDZ/MPXQtoSH7HN1ur7INcm4ecYHyizoFidTEsI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Ur58AiZhfr5Hr0iYx+YiyKk+tadSdAkY4bOc35aO4Hq7Mkh2K4T2rVOO5c6JZJgJ/
	 iGi1++YYnS++4YaVCVPjo9lvOgEg+c1P1Bq7YlfzQY2Jy2VFFTpJE8o434zLj3WhMk
	 2mQlQAqmYXuUdcT3MwDKJEGUxYTCGxxGcdRu9s+Y8/E8DmbpbRG50oXS5Pt+WoHFZD
	 dOc1YtU8rjlXKzIl55hpLShl9zskyY6MUOkupjEgT1Ua7+VmENgbWt8sFZ+Jw2k6eo
	 wz1M2eXSSv2BXdcaVzrJkGrGpP0X5J6072WUYMIrm6xosFiKvIHl+OWTf71rZYm+cv
	 jXzN5XPhhYbEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C3ABB80B59;
	Tue, 29 Dec 2026 13:59:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D38B296
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:59:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1E92C4007C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:59:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dY1kynkIM2QB for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 13:59:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 66BDF4006F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 66BDF4006F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:59:05 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 4513C1A1AF6;
 Tue, 29 Dec 2026 13:59:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1228E60772;
 Tue, 29 Dec 2026 13:59:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D18871155006C; Tue, 29 Dec 2026 14:59:02 +0100 (CET)
Date: Tue, 29 Dec 2026 14:59:01 +0100
To: William Sherrer <william.sherrer1@gmail.com>
Cc: buildroot@buildroot.org, giulio.benetti@benettiengineering.com
Message-ID: <azO8oTgjL6YzAyKC@windsurf>
References: <20261228175614.3709502-1-william.sherrer1@gmail.com>
 <20261229134731.972453-1-william.sherrer1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229134731.972453-1-william.sherrer1@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 1/1] package/pkg-cargo: add support for a
 crates.io mirror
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 08:47:31AM -0500, William Sherrer wrote:
> Cargo packages are vendored at download time with the "cargo vendor"
> command. This always fetches crates from crates.io. On a network without
> internet access, a package that is not already vendored could not be
> downloaded, even when a local mirror is available.
> 
> Cargo can use a mirror instead of crates.io, which is called "source
> replacement".
> 
> See: https://doc.rust-lang.org/cargo/reference/source-replacement.html
> 
> "cargo vendor" ignores source replacement unless the
> `--respect-source-config` flag is present. A new source is usually
> defined in the config.toml, but this commit uses the `--config` option
> to avoid installing a file during the build process.
> 
> Add a BR2_CARGO_MIRROR option, similar to BR2_GOPROXY. When it is set,
> pass `--respect-source-config` and the mirror URL to "cargo vendor". It
> defaults to an empty string, since crates.io is the default setting. The
> URL is passed as a variable in PKG_COMMON_CARGO_ENV so that Python or
> other packages that vendor crates can use the mirror too.
> 
> The mirror is defined as a registry rather than a source, because cargo
> rejects two sources with the same URL. This happens when the user's own
> `~/.cargo/config.toml` already points to the same mirror.
> 
> Signed-off-by: William Sherrer <william.sherrer1@gmail.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
