Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48EF606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=a8rhcEWE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9783A80A84;
	Sat, 26 Dec 2026 21:07:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0of8AiPy5mrO; Sat, 26 Dec 2026 21:07:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BD3D480A78
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798319270;
	b=dRnZTceD8Uru/oLzm8QULLr5Pg2So5UpBPxiVqLo+A1WWdTVZZEyEpVLaZBg7aIBYsi3
	 8HcuUM3EfgStK7PImddLWXp7BgvgtfHIAJuo6B5Y4uglTBotgUWXk9hzt4gaNTsW2wDsj
	 2VEX7yfO/WE846zzQ5Vk7/1vAAIc4QWiNtPyLXZhBQoReDFamS2GUMaR3+nBD7rV1ebwj
	 D2iDphHVZomPqL7vibVh/XCtZp+7ib9+PgDHEFqeHeXf6r+9b2ctmF85YVrW1Km6f8XE7
	 BUIJ56edf2IVMq0RRDczRF5d5F8oG9opjv7msANtYqqQquaVfffECbkMVncrZVt9ReA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798319270;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+U7gijHncl96mjWjzcJbm/ydyAKiM5nCmXgdrboU6H8=;
	b=aEMoiUKOQILGJJ73qRCzZphBjQ/FTiAuS+q5x4rXdIqvye6zUwAVvxakw04l/hFBGd9a
	 KCu1t6rFNhEXgE+XjYn+OrMWUz6m+YfVN04QgnrOTutppWS7YCEIajt07YkxTpMsOVzZM
	 yqI2GFUzPRAaEUY4C6QgTI0s4EHPSgv1hjGs5Cjct9/jNqdBmIoM1iyGIYwXXB/JcKpMk
	 +klXDoFTJ7rWsbE044TMmWlOqXfrGyB1flgNP2q9/FrgXFyU1aBwBER3pJnpbW3KG6RxP
	 FygXdiEDHZn3pi2S50ZJcBhp4PvjuoQf0D65OJNw69+n8LbnPL7hANxEFxnY510FyXg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798319270;
	bh=+U7gijHncl96mjWjzcJbm/ydyAKiM5nCmXgdrboU6H8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=a8rhcEWEQ1wzblt8rURq/j9faudC8Isl7d/uwWscfKHOHvlJqVhN/Rvt+8+NM/j1Y
	 g9AV8IPDCFzQj0cRQYRnTXGweNmmC5b0sObgktQmQYWzXWACW2Z05ZNYBUy3wmOdnx
	 k7uF/V5W6A0vDsq8bjHPmwbUF8w4VamcBHi6u1q0bYwBHEz3sB8jpuRr+k9hJsppUY
	 HSPiASFvAlTaF80ZX75iCqcKDRJUm5sJntVOpXVelCgIJCksbIzRHnoJK3KPSEMtGv
	 JEaKGcTNxXpIVAo9+mDLEIA4ot7A7LJHgTzJSBMrGSmIv8V1EyR0ZR4x4qJdmHMp4l
	 PPrKobqzbRcBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD3D480A78;
	Sat, 26 Dec 2026 21:07:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 314FAD3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:07:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2CA53605F7
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:07:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AuH98iuxncD8 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:07:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 13BB7605D4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 13BB7605D4
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:07:47 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 6DE714E41A6E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:07:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3B673608A6;
 Sat, 26 Dec 2026 21:07:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id ED0C611550051; Sat, 26 Dec 2026 22:07:43 +0100 (CET)
Date: Sat, 26 Dec 2026 22:07:42 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <azAsmvYrdwUbn9NX@windsurf>
References: <20261005142018.829730-1-yegorslists@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261005142018.829730-1-yegorslists@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/qt5/qt5opcua: fix build with mbedtls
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Oct 05, 2026 at 04:20:18PM +0200, Yegor Yefremov via buildroot wrote:
> From: Yegor Yefremov <yegorslists@googlemail.com>
> 
> qt5opcua builds the copy of open62541 1.0.0 bundled with qtopcua,
> which only supports the mbedtls 2.x API. Since commit 3481a9643f
> ("package/mbedtls: bump to version 3.6.3.1"), the build fails when
> mbedtls is enabled:
> 
>   3rdparty/open62541/open62541.c:49457:27: error: 'mbedtls_x509_crt' has no member named 'key_usage'; did you mean 'ext_key_usage'?
> 
> Disable the mbedtls feature of qtopcua, so that the bundled open62541
> is built without encryption support, as it already is when mbedtls is
> not enabled. Pass the option unconditionally, as qtopcua detects
> mbedtls automatically when it is present in staging.
> 
> Using the open62541 package instead (-system-open62541) is not
> possible: qtopcua 5.15 includes the amalgamated open62541.h header and
> uses the open62541 1.0 API, while the open62541 package provides
> version 1.3.15 with separate headers.
> 
> Fixes:
> - https://autobuild.buildroot.org/results/1f06b1efdde65fcd99ff79a63ed01b749788dec8/
> - https://autobuild.buildroot.org/results/30852221a9d89d4720c4d6aa003f0eac4b8289aa/
> - https://autobuild.buildroot.org/results/d2270d4f3cd54d036a20cfd0df556eac45e34a0d/
> 
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
> Assisted-by: Claude:claude-opus-5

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
