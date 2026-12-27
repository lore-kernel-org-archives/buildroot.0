Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80385606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 22:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EdV5hKRz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 591AB8083A;
	Sun, 27 Dec 2026 22:42:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ziD0OosmuNCf; Sun, 27 Dec 2026 22:42:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 71BBC8070E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798411376;
	b=Yof/Evy+7QDFEf61c/nAeDxKHeTlo3aTiLu2AJ4vWuu6jQ28HGl4Qv3jcek2UMFDpxCU
	 M80HpZJhwov/+7WGvlBqI/pI0e0NDA0/MpVhCtEsv3q2xwUSlnKSz4vJRtsZShYhhPjUG
	 4AMTQEffiuQZMQDwXfKbjydItAWFl5S3EeDesMZIL6C6k1W5JRtx0Jvj7d3V3kOpcIvIp
	 0PvkdB2j3yACmNHPvnAN53ODJAqg6mNi5Kl1dbMRshEjnT9cHieTc92pmU9PK5caE0ANj
	 28HWUW/sSbAqSz8AY3t9xMtwEFyqGeU2qd7VYjBjWk3Gb+RHxfDaly8+q6AynjHMC7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798411376;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=R6b4FQ6C7FcULoJlE91KTMINMUGvtq5B+0HU2Ifui78=;
	b=XM4uoi+oBPJQ79v8g/DNjXfBOpweMOckNrFkkbsCvMmOS+j2P47uwTNc4yUWXHy2Mt5d
	 zj6Rw7wgtgiGZtqhQSdFms7OUNh6OevnyJuDX/nIY45oav4JHL6N4cQ+JvgaIZNGG3QSr
	 BVIc9WD8PeDj8L9qU84JgY6wqzHcqOhPqOea6POLJoCOQDrHDTN9LL3ZbX+K30nWiumCY
	 Ki1UCVvIrP5oiy1mVMwxr9rrt6ndGQeP/H5RljSK6zVVKSZH0VBXNbDit0Mq5qgZxS35x
	 C+Dep9qcE/X/AwV/Sx8U4Rh1KG7HQmEcnBr5RCHz75Rdjx/4Ut7bDF5LAJCZYaHOy5w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798411376;
	bh=R6b4FQ6C7FcULoJlE91KTMINMUGvtq5B+0HU2Ifui78=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=EdV5hKRz4ScTZw74az26Wd4wHEXVk5vHUrMJOAssYImSEgWVOnUiEWegoHCYBV3Gk
	 vjk5tiucsmdIPCifrHA44kg2SWGNvAUdAGaa56UqaNZr/stZXDFhioEElFd33LhOov
	 6oBCdV8IYrbX6b0aY253k39Xc8Cil8XDiD1W7V7D+3UXhy/FUA09NuW/4liF5L/UAL
	 dxjwkwxgWvEh5YXnmx3ioVXgTlm0zkm8mTeElThlnEN/hr0yFYzZmVnjbKnxA0prbj
	 LBwgpKOscqQKINkD7hGRxANW7WCkz/zk7QV28IKgwjgSNGGpCYg/Cdipb0DhfI4HaS
	 fjMK6djYTPBkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 71BBC8070E;
	Sun, 27 Dec 2026 22:42:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B850A0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:42:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7C89F605D3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:42:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F-yr65qlsriq for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 22:42:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8C969605CE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8C969605CE
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:42:54 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 26DAF1A1C69;
 Sun, 27 Dec 2026 22:42:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E9AE0604C9;
 Sun, 27 Dec 2026 22:42:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 206C411550051; Sun, 27 Dec 2026 23:42:51 +0100 (CET)
Date: Sun, 27 Dec 2026 23:42:50 +0100
To: Paul Elder <paul.elder@ideasonboard.com>
Cc: buildroot@buildroot.org, laurent.pinchart@ideasonboard.com, 
 sakari.ailus@iki.fi, giulio.benetti@benettiengineering.com
Message-ID: <azGUSqPXDGpVV_r-@windsurf>
References: <20261212154826.637311-1-paul.elder@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261212154826.637311-1-paul.elder@ideasonboard.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/raw2rgbpnm: Update version to fix
 sign compare errors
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

On Sun, Dec 13, 2026 at 12:48:25AM +0900, Paul Elder wrote:
> Update the version of raw2rgbpnm to fix a sign compare error that has
> been showing up in the autobuilder failures:
> 
> /home/autobuild/autobuild/instance-5/output-1/host/bin/mips64el-buildroot-linux-gnu-gcc -Iraw2rgbpnm.p -I. -I.. -I../include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -Werror -O3 -Wno-missing-field-initializers -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -Os -g0 -D_FORTIFY_SOURCE=1 -MD -MQ raw2rgbpnm.p/raw2rgbpnm.c.o -MF raw2rgbpnm.p/raw2rgbpnm.c.o.d -o raw2rgbpnm.p/raw2rgbpnm.c.o -c ../raw2rgbpnm.c
> ../raw2rgbpnm.c: In function 'read_raw_data':
> ../raw2rgbpnm.c:173:36: error: comparison of integer expressions of different signedness: 'unsigned int' and 'long int' [-Werror=sign-compare]
>   173 |                 if (UINT_MAX / bpp < file_size)
>       |                                    ^
> ../raw2rgbpnm.c:185:23: error: comparison of integer expressions of different signedness: 'long int' and 'unsigned int' [-Werror=sign-compare]
>   185 |         if (file_size > UINT_MAX)
>       |                       ^
> 
> Signed-off-by: Paul Elder <paul.elder@ideasonboard.com>

I've applied, but only after applying the fixes from Giulio, so I
changed the commit log, and ensured that the version bump drops the
patch that was backported.

Thanks!

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
