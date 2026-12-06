Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A819A606A33F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 13:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QA/J3lX3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6FF7C6064A;
	Sun,  6 Dec 2026 13:29:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fmRjty-mzmAS; Sun,  6 Dec 2026 13:29:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6CB846061F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796563790;
	b=TVZnIzOjAZFwciLUfA7Dv+boDicdPvzWFXD196rJVP+A41yiXUyN8lQK9B7m/DGiKTHD
	 pnmt/JJaHmp1vqUo5Z19TZ0DM9PcwIYE7GoYOmnnvVUToEAyv4XS0vCYWpZEtrP7X9lYI
	 8FH2ng8Pbiv7GBADdD55fv08rfU56hpitoIGlUarz5PM1l4Bn5655hDuYbsURPIRF7A+f
	 7FTi2QzksWTxTcGRlBNAEpSEHQ05f9uz8SCUb6edxJbTgl+Dtxn1/8DUfTk/3ayWjFtfd
	 wOiyCOLaBQafCbRetYqiEYAoi5uVW6z+KZZEqFc8EMshTpK1DwAsf2adccw0ZKuS4wg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796563790;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=j0WjKLCrlQI4dX//t24OvzrNFwY720kKpsa1FT+4oDI=;
	b=bQzBKLPskWd5ruD1d2Qt/vrnJwCt8phY6DHv5y717uN8dgXCIq1DIiP+6NrmvdZEOjgf
	 XGZsWXkUf7Yp1qKw4ywGAQuFq7ZzTi3CczHmeb0E1XEzo0gY3vn3paotMpE395Uhis3RD
	 YM96t/X9B+/5MhV/cBaS30wIAWxU5DXZPbpE+3+NpEyomnNveTvtCW9/rjRME5HpwGneQ
	 yjSZuz9EhCZioZkFrD2WozgoaIlBQERqQuUmCc7enlSV7FV1RNEM8VroWHUdEb6fPnNDG
	 WGXPl2KKxx+FQPXkDaXXLJ7FqHhEnZVe5k2lXAAgAnu812TdkxiSp2/XZp7BqUUtiJw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796563790;
	bh=j0WjKLCrlQI4dX//t24OvzrNFwY720kKpsa1FT+4oDI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=QA/J3lX3fQR83PZce+FR/c9YEwSXeMziTYdBFfRFM/Dfd59nvI7yzco/sxu5GwwRQ
	 hnL++5Vi6tWHo9OOptNI9ETFNx5FWUnugPlobCU6L20ZSj0tQ5QUSCLG2RwvavlOQ8
	 TaGXoIQgA3NYSiuOxBguCor711Iu1MOM+exx6yk3Fco0OzWcwPvbS7aup3uGfQD4lg
	 UoHb3RPMJ3PUJrawgWKFZ1iLXKIZHkVW7oXdhMP2yKr5j8u+dCgtsUGH2SuABE159D
	 gf2sFaPmgxeppzRErgEoMPQRd07mDR7nPEE7Q2ZJfNMs8q/y0HfeIup8FdKXUgvHKa
	 k6DVEVAmse6/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6CB846061F;
	Sun,  6 Dec 2026 13:29:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7951036A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 13:29:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6AE17400AE
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 13:29:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xyvfo-nUf-qX for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 13:29:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 561884007C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 561884007C
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 13:29:47 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id D11AC2C85547;
 Sun, 06 Dec 2026 14:29:45 +0100 (CET)
Message-ID: <3addab23-9a78-484c-9127-bfe916664ddf@bubu1.eu>
Date: Sun, 6 Dec 2026 14:29:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Eric Le Bihan <eric.le.bihan.dev@free.fr>
References: <20261205233856.2322231-1-fiona.klute@gmx.de>
Content-Language: en-US
In-Reply-To: <20261205233856.2322231-1-fiona.klute@gmx.de>
Subject: Re: [Buildroot] [PATCH 1/1] package/eudev: drop unconditional
 --enable-kmod from EUDEV_CONF_OPTS
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/6/26 00:38, Fiona Klute via buildroot wrote:
> Either --enable-kmod or --disable-kmod is added depending on
> BR2_PACKAGE_EUDEV_MODULE_LOADING since commit
> 46d9fdff48c106c22f6d96cad8b9011f28baf653, making the unconditional
> option redundant and possibly conflicting.
> 
> Fixes: 46d9fdff48c106c22f6d96cad8b9011f28baf653 ("package/eudev: make kmod support optional")
> 
> Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
> ---
Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
