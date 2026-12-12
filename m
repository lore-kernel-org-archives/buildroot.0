Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173DF606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 16:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QCThdYDn;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=RSuxoFBQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2D64E81292;
	Sat, 12 Dec 2026 16:03:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wgfHnGsvYQkM; Sat, 12 Dec 2026 16:03:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1A709811D0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797091430;
	b=iDEjCKs7iyA4CyQOZeXo2kqq99WJMuSECEfKBUMUF3tPtnmJL0yStz4bbgwMYBrK6n88
	 Wy5fotwmkeJMGTfjoyDyrq4Eh0lgFSSDAI7JLMSE0nlzGalRr8jRm2ibSk+4OR5ao9q46
	 pIBoqltlTCm+0CU2AvxlnBwX/01f9myH1kfm7/zERfbqQd2G5kVtesJ3ajWiuw1eNc8t4
	 lyVs01Rq3AzsgI21/PC7hUiOwJSr+pGvAlweyaeVHXgDzUs7T5rJaam7X5WPtpmdXz2UU
	 T9olnSp0GGla2sNK+7j0ArovsUBy5QD65UeEMmXxvsVkNV2ZfjNPo4KahEqvbeIHFcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797091430;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Received:Received:X-Yandex-Fwd:DKIM-Signature:Date:From:To:
	 Cc:Message-ID:References:MIME-Version:Content-Disposition:In-Reply-To:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5pxBCr09PhdPEZfXqLiRPTxDCkqxh6sBJV6juUc75yQ=;
	b=OXKB9r5muL0CTI1EKV9tTkI6DmlfZy9sbVhAgQOZ1ls5d/cwn3JbHStpqdmkoKrMoshR
	 M11uG56qr84FSlKmwYg4j+KQRK6NCKKqmWJUYNPLxetoq71IuZsvW0ujmd6hrnsg5A9WE
	 yXAFbwY09nBI9TB6nS0+0l4/Uh3O+Mxy0epa6oCIUKcn8wDwQmJ8pYYs1Azx72xR0s82w
	 Cut3vFGdurdMHD++HlPSvvzDv4mJ7GVsdMViGzw+rtUKKyr+uWIykAbqTV6E+2MpoPdEh
	 zD1fEhmdUDUFneZa6wgv443yEy5s7CiNvoPG13mSNk9UBj9N3weIzyEO2K+kz1h1AkQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797091430;
	bh=5pxBCr09PhdPEZfXqLiRPTxDCkqxh6sBJV6juUc75yQ=;
	h=Date:From:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QCThdYDngA+oZ7jUcjmOAQomdI1LLO/4FgmGHHEsXIFkPrFF1JGUY9TI3cq4te56y
	 E5ERCJWI7YCld6HuPulWqRrJnt2x2pm9mX79sEASSsOYLQ9PspgRmvaFlfSEvbYYg2
	 GhF3gkrd8Uqv4i4SrDRo2V82Il6AQI44VxCsOxY2p0q/5KzLaZcU1tS++gab/iVl1P
	 a1FAGvuql0G48ntWtKFO08ggtWGr9+VU3sUOfdhoXP/cceXX2IMbcVOs/Yw38HdpKu
	 +Hduiy6w1IJI5zwnMsNmqJs1YgKngUWwAyG0a4PN1Qy/oNKX7FsyzNaVVL0xgiQT6N
	 tOhpcGYqR/90w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A709811D0;
	Sat, 12 Dec 2026 16:03:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D919136A
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:03:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CABE140B1B
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:03:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sDsGhlz3BT4d for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 16:03:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6035940B45
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=178.154.239.89
X-Greylist: delayed 26826 seconds by postgrey-1.37 at util1.osuosl.org;
 Sat, 12 Dec 2026 16:03:45 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256
 header.s=mail header.b=RSuxoFBQ
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.154.239.89;
 helo=forward204a.mail.yandex.net; envelope-from=tarelovma@yandex.ru;
 receiver=<UNKNOWN> 
Received: from forward204a.mail.yandex.net (forward204a.mail.yandex.net
 [178.154.239.89])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6035940B45
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:03:44 +0000 (UTC)
Received: from forward501a.mail.yandex.net (forward501a.mail.yandex.net
 [IPv6:2a02:6b8:c0e:500:1:45:d181:d501])
 by forward204a.mail.yandex.net (postfix) with ESMTPS id E39B080AF5
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 19:03:36 +0300 (MSK)
Received: from mail-nwsmtp-smtp-production-main-51
 (mail-nwsmtp-smtp-production-main-51.yp-c.yandex.net)
 by forward501a.mail.yandex.net (postfix) with ESMTPS id 9D6C6806BD;
 Sat, 12 Dec 2026 19:03:20 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-51 with ESMTPSA id
 I3YNkabXAW20-RoOE1L9i; Sat, 12 Dec 2026 19:03:20 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1797091400; bh=C+I9cSyOLgGc7ZzkjklsfHvwlt2tPIZ31wAUw5MaHqQ=;
 h=Message-ID:Subject:References:To:From:In-Reply-To:Cc:Date;
 b=RSuxoFBQtxLTmHcFSYdfXsqH+PqQ5IeIfOlX5M/1ZhqQRI1v+ZDx3vS4f7rnbavBx
 2tt55ty64rcj0XvoX8ZZOOFsBbtSvh18vSUabXDJvGrttLLIhyZ6hOxLftCof9iG2K
 gLt29vzTGpBtz5IGP2wZlwBDwcReURdYjlmFfTGc=
Authentication-Results: mail-nwsmtp-smtp-production-main-51;
 dkim=pass header.i=@yandex.ru
Date: Sat, 12 Dec 2026 19:03:19 +0300
From: Maxim Tarelov <tarelovma@yandex.ru>
To: Petr Vorel <petr.vorel@gmail.com>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org, Julien Olivain <ju.o@free.fr>
Message-ID: <ax1wR-pxcROKmPYj@tokyo>
References: <20260114192413.569151-1-tarelovma@yandex.ru>
 <20261210162557.2062468-1-giulio.benetti@benettiengineering.com>
 <20261211224225.GA232331@pevik>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211224225.GA232331@pevik>
Subject: Re: [Buildroot] [PATCH 1/1] package/ltp-testsuite: kirk needs
 python3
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	UNPARSEABLE_RELAY autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:42:25PM +0100, Petr Vorel wrote:
> Hi Maxim, Giulio,
> 
> > Hi Maxim,
> 
> > On 14/01/26, Maxim Tarelov wrote:
> > > +	select BR2_PACKAGE_PYTHON3
> 
> Oh, no :).

Oh, what you remembered and raised from oblivion :)

> Anyway, for a quick testing single reproducer can be run manually (any LTP test
> can be run manually). Maxim, do you really run whole LTP testsuite on SUT? kirk
> supports running over SSH, QEMU, own LTX protocol, experimental (still) parallel
> execution, ...

I already forgot about this proposal/patches. I've made small changes to
my use cases and am getting by with them. I an also completely satisfied
with Petr's explanations, which he has already described in detail
above regarding kirk and remote launch.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
