Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75B5606A68B
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SxUnyt7u
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 83E8880845;
	Mon, 28 Dec 2026 16:28:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UqKjZ_TI_XfN; Mon, 28 Dec 2026 16:28:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A197D8084A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798475324;
	b=V9/Db9nEWxDr88ZskpPijyT8ETnW35uHP/fqleB9mDK4cvyWNyPXDoXDFXVRLiFbMk1b
	 9+JTRuz/4fg9mNo78SdM76V7Db0BeXIOUhRfy3jAFyeR4q8ZCrXV7nvP2AgqAoUNsnAPh
	 WEy2C9xBfn+cpjk/gMRCztWLLUogaRviLcPvYZ8n3ctH3sz76eVZI/oF0xZfDiStZFdPA
	 xDjnbRx6UL0/0zTFm9qBJRDVSz1fF7kvkIpeCc3kOWUKxFMkjIIkYVE+sR3QThtw4kOox
	 JSdzYtg8Tdm55j7N37F8rcNiUZCrlWvS+PkLwtnmkLmtY2ItjwMaQq2mBtj/6j9PCWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798475324;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=UP/qBsPpiq421EUBvr2YE8ruCFZCc1+VYYKuy8HeJkE=;
	b=n5MmvUhp3wzZgdO5atBCFhDV5ghR51mTe+BHrpDaQn3OWapTgx9utSaOXHpvyiBBquKc
	 EQ/5xbLywx4Ptvb9UsKN4B//4hA9L4iKMXm2y91hcjIC/GWPcW0u2kYEpoj+xrWq9MReK
	 1gwfQOCX2vypTSk9QjnPci+p/5mCmb+7eIK6v8HtYDTrJW9vkdj/UBqolOmGKpDzdeubr
	 xijG7VhMlGAbunqxMPlCk2Mqeoq9c7061PWO7mtTPW1Dv+2VRizQ9NqsCgniF3VE9y+Hy
	 GWa4BqxqYoY+Wyq4gtefxZWJ86tPdQB0LgCZG7ccfqz7YnyIrEaVWNrnfY3Kw+CRh5A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798475324;
	bh=UP/qBsPpiq421EUBvr2YE8ruCFZCc1+VYYKuy8HeJkE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=SxUnyt7u8KAogtrbLu640dDCI5Ob3j1Tffx7eYn93ze162qCFo9cJPrvTDWXsfAuT
	 IwCArb256KljkQIPRmNyKc5b/Y7fPLpUb3pFCNuAh4qbfnxay8dI49SIKU0qcMU7W7
	 rAeUofarscgt1O1ucuaSEnJ5P6TicdIZZh1bt0CGqSUK7siqIzheuaXhnlCsZXx1he
	 TrOQtkZlu8PUP837wT3lnfnCXcwe+idngoEkf8Gg8jUUVau/G42i77SEpso+Mwhhct
	 UckcMdcviAMl0DumYjOO9pGOsPT1MwHxAf+VP1FroecmcMVMLl0sG2otHI7xXNnWuo
	 xdXmvdPQ1tXfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A197D8084A;
	Mon, 28 Dec 2026 16:28:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 754102FE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:28:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 72FBC8084A
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:28:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dc2oWmEQ8sqE for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:28:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9A6EE80845
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9A6EE80845
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:28:42 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 27CDC4E41B05
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:28:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E80CB60776;
 Mon, 28 Dec 2026 16:28:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2FD9811550051; Mon, 28 Dec 2026 17:28:39 +0100 (CET)
Date: Mon, 28 Dec 2026 17:28:39 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azKONE0NaK7adhqb@windsurf>
References: <20261228170951.1736495-06-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228170951.1736495-06-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/rtl8723bu: bump to version
 2026-12-28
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

On Mon, Dec 28, 2026 at 05:10:39PM +0100, Giulio Benetti wrote:
> This version fixes the build with Linux 7.4, which removed ndo_do_ioctl
> from struct net_device_ops and changed the cfg80211 key ops to take an
> enum nl80211_key_type instead of bool pairwise:
> 
> os_dep/os_intfs.c:645:30: error: 'const struct net_device_ops' has no member named 'ndo_do_ioctl'; did you mean 'ndo_eth_ioctl'?
> 
> Fixes: b13b064aaa1d ("linux: bump latest version to 7.4")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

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
