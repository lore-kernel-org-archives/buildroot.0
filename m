Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB10606A505
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 16:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KrJboYMJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2901540433;
	Tue, 29 Dec 2026 16:22:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F0N8oko__gPM; Tue, 29 Dec 2026 16:22:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8853F403EE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798561339;
	b=fmAW6CMETiBgq32uf5Plc0S5paXRxy/F6J4TS3b0m3ibrSm3YmUne6hGs9owpDvcPajf
	 BuI2sC2eNv0zZHHvZZQd+69k6s1vvMBMCCWEgd16Eg8HC+whf15fpO8UU7L/b/Wsz5JV6
	 CNZgQbM8zRVRIYVSn3C/DfjcVO0lIorALuThKRI2gRG2nm47ARo2yZmYnB8Qa9m/3GXf1
	 uzf18Evef9LHmZzw7zJ32YUDqxKcOm2LzKlD+DHpPt+7fp1H712j+YvQqPdh1tvAKlF2x
	 LgiUUWy4QoWILPyqfa1hM5j5N0+7ODw9P3kpOMOLhegJYoR8Liy3jiotnpeJAffugNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561339;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=wMSohLuDUlmN1Fe5Lu5nTLIne1IINhnmwLOpkNQq1yI=;
	b=WxNyXeVTsH3FFo9zamwPQfjLQaIPQCScsTaoftkIbeb/5re27oAgZEUyAaFjZ7ZNqbur
	 GSCFpus+9UH60omMa3Cn81BgJkRDNUN833PuQRyLzQdfUukmbiZCIsJuzsTtjIpkFoP7E
	 JDJ089WvCn+E4nH4MFAd/GfOxtfDnKEZdHemGF9UJwl3s7SrwYU4K7jDtDWvSP2azyYGs
	 DTMvwVCyCTG7FHkankbGdz7mamFPv7BIgGFFU4FIVu1HjX15CKCTzejGwefuLne3Qjirc
	 bftIR5NUj8auhSZV97gcbDIcFi21rN6kEt8n5cCJLYBeeCC6ptN27t8tx7aXUOEmb1g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798561339;
	bh=wMSohLuDUlmN1Fe5Lu5nTLIne1IINhnmwLOpkNQq1yI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=KrJboYMJtCj7TpLUTax1vWIJ8dbfVBq1K15fgBQposSeMgLJjBGepHqx9JYr4uSv8
	 /IoDgEFthefQQXBL3mlGm9BY5IrPy8s546LRJ44hwLjrfeWcZMPOkNNQbaDg0xsran
	 P17jLNVi5IoYUQ6FFQKmlPqAJMM5h3M8qV7u7Ztsxrfgap6XVvJbrm4+8C8MYk3e+K
	 bDXnIu+v+PONOdOcWKbRQk4DTGuFv3kuPQaHDQK97pqzC/pQhGBAZ91pRoVQS6bXLN
	 OSpvinaGxEqHPf1wPxjm5mEOH5/raTnm7OiCowrVsV4GdnyrjvSogV2RSsun9vWLRt
	 L9G3Q399QS/YQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8853F403EE;
	Tue, 29 Dec 2026 16:22:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9676F43
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:22:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7B093606D5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:22:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a7phSYGH1CEx for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 16:22:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9B811606DC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9B811606DC
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:22:14 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 0F43D4E41B27
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:22:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CCC3160772;
 Tue, 29 Dec 2026 16:22:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DC63111550051; Tue, 29 Dec 2026 17:22:11 +0100 (CET)
Date: Tue, 29 Dec 2026 17:22:10 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azPeLzqymvPYv-Zw@windsurf>
References: <20261229142449.567346-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229142449.567346-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/libcurl: set wolfSSL CA bundle
 conditionally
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

On Tue, Dec 29, 2026 at 03:24:49PM +0100, Angelo Compagnucci wrote:
> libcurl with wolfSSL always has a default CA bundle. When the
> ca-certificates package is not selected, the file does not exist, and
> the programs that set only their own CA directory fail:
> 
>   curl: (77) error setting certificate verify locations:
>   CAfile: /etc/ssl/certs/ca-certificates.crt CApath: /etc/my-certs
> 
> Pass the path of the bundle only when ca-certificates is selected, as
> already done for GnuTLS and mbedTLS.
> 
> Fixes: b4d301c641 ("package/libcurl: fix missing CA bundle when wolfssl is SSL/TLS provider")
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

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
