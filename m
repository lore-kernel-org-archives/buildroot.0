Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284CB606A31A
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 21:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kjlAeFOw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 00ABD80F32;
	Mon, 30 Nov 2026 21:10:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TstrxD_m_inQ; Mon, 30 Nov 2026 21:10:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 01A8E80F26
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796073043;
	b=Sr0UlJxgd2U0ZvrNiOMqlMwph/uA3L9RF9/krPTOClqQrJ6eGkywvAdTbZz3Z4WSbhQt
	 Swqu/CQXQOsgQ6yXpkyjs5hx+cYa6SGPOTUqlzLqSkh0W77pkt5rUwcE9IpcN4iftO6n4
	 x20ElWToMYfDnpFe5Zcrt2PAGG5mCKVf9hlnzuCzoLEKlsHQLEOw2sz/mQ6lR3/6sCRCm
	 zhtyLMRek7SDCJd8WxXFoWQOaNyzMUYvTmSAbnpgULhj+Gm6PsIiG3XKNqLdm73wj77nR
	 R3E+moCna2vPyfDc0LROdZ9x9JT3emSme4zxOWFJ+G8yei11RLl2Mok8rC3wgALlovA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796073043;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=+KLO68PjG/tzTNlxaYex3VYTWN557ZtmHABm52S6+sY=;
	b=dSIlz9a3HCs6K5NNsP85S93he1b2gZSAjiXsUq1bRrhrbaPwld8jus7he+fOeWui3nMQ
	 E52Hzcir5N9ADCYJyf/Br5qHrHd+GSekO1TiZ14jRWwvu27nivA6MEGBaiPzyWiqK68xH
	 LpLj98HlAhI4BemOJCHDd971GXPvxMKftNyWp06q0OpXGxBjFqaT0U0KSbaAacavfPSdQ
	 LVOEo682u7oN1BXXLlRkVM2Hl0mtfjrM0/Mi69tIGflhGy1J7y1A3eQtkCcHUkDhcLTpa
	 IPH7br6PfuH9EDSrW7HDZfNHpcWA9NwBuWgY1CYlkfU7LNgmrlXVpCrrUSW3X9tgdlg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796073043;
	bh=+KLO68PjG/tzTNlxaYex3VYTWN557ZtmHABm52S6+sY=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kjlAeFOwJ2nznRVgwkesj95DgdGdkmshbmKG3Ch4g7b+EP9OJQmwLAxzu8f4JAK8q
	 sW58r+qpM6CJKvx6PUyu0KCoRjdO+1YkMIJsyG8mW3QrRIjbOITbnRf3c1bQfrSa4R
	 OX0de7ZDPyWIKF+PQoFZTyoqTcaBYs+7xLeFqM24h1vm8bl0UGe0pgNzlvyloQGMaA
	 GxB3h1ZnSLzDzG9gmZcUM3VTUnB0ns+fQiVvEW2oHkZhnTlFBdgZ6L7+T8a418qujS
	 MGpfDutknQ2GJwAHDpMVgzwoMqRQMaSur2RTQZoIMtyUPgpBNmkgEdD2FQPA/V+pkJ
	 l0Q9WAdSc19bQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 01A8E80F26;
	Mon, 30 Nov 2026 21:10:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CACD5D1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 21:10:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AD25D4031C
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 21:10:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZsGIuBDX1E6y for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 21:10:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7301B40246
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7301B40246
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 21:10:39 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id BDC3E19F58A;
 Mon, 30 Nov 2026 22:10:33 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Mon, 30 Nov 2026 22:10:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 30 Nov 2026 22:10:33 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org, Mahyar Koshkouei <mahyar.koshkouei@gmail.com>
In-Reply-To: <20261130175244.184155-1-bernd@kuhls.net>
References: <20261130175244.184155-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <2c638f25e6b408787b45e6f0ae5c423b@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/ffmpeg: bump version to 9.0.3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/2026 18:52, Bernd Kuhls wrote:
> https://code.ffmpeg.org/FFmpeg/FFmpeg/src/tag/n9.0.3/Changelog
> 
> Rebased patch 0001.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
