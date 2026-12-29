Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08B0606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 22:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SR/fb3OL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A65F5404D0;
	Tue, 29 Dec 2026 22:20:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3pK4bc_V3T-F; Tue, 29 Dec 2026 22:20:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B01BD40596
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798582811;
	b=mhINx7xpRvtwo5c+8ugrYX1A/fFr8fyUbghQVJkLiHaNBj+FJcuv2Q8IFOJCtrLwnk91
	 3A1CXAT1HJe7x6hAywAtcDk/EFq+m1JrKN7qxQG42K1QsZvHtetczD1nfsV9DM6Cob2Te
	 iAz7w/D9ZxjYOMvLK5dt4kjtINesBaHmOP9Brci2LYqF4hbWoI3etvAzggbpvI/dp3vqL
	 1Od2Z+1+G3rQjowo432whd9TnAASTVOxftt8yAQZDF9CkQWMBkWRG7BC121vASADlXuZn
	 ooV6nhvsgGKQFS2YthE2zAs6e0zoZGs6IKatyOcPG1rgzvD9R1QSPLn4Q/3a21uylWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798582811;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=OTEsgow64Et+ajA0edpIgNSfeG21kxVy3eFbL9/UfD8=;
	b=lLIvEhF+0BmPy2tNvJE6VBnmmKWPScZdqO/xj/CDYJxfAE/Erl+WegyLbRcwGPGHHP6B
	 Xj5SD3i6PDeN3Cc1lAt88zNg/pRPc1eKRKmrKRRIzN6ewDtWZ4UNZFQSJszw0IDURT5Y7
	 wSBW0Lm3C3FKg3BnJbX/j76juVuVy/Ln/IXCvNcJnkbBSfjYRGs4VUW0WS3arSnS99ZCr
	 7crDOTz/O7PMIqtsnQZGgEFhd42gP1bG/sxZPcabX2Di0C7XSJJUuPusyXjOfvCi0Mjxp
	 QvBCxNtT/FTeORAvRMCibi5NqrH/PF6AKigYpWTaxBXQtaP4p2AZFva9PaSwpB1p1Jg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798582811;
	bh=OTEsgow64Et+ajA0edpIgNSfeG21kxVy3eFbL9/UfD8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=SR/fb3OL/ohIpqkLdASR8cgFxCCn1FKxxslXZbuUe7vjctDME46hlVKGTOYLEsZLC
	 sIUt77qxQAaqIPpfMEdy1P0aqQwthGMVy9nXmIE5RnnquHyaFfpZw0MMogUBqj97cA
	 tKUn1fZHinUsklb/Aj4PAwI3TWLWW9PTtzNgqCn4wShVRjJB4mMrTdKQOXoSifmcFp
	 i1/btQ/klYrn89cOSjhoq1UCSDUlMFItHxKM8mcgi/Ocuunu4nUk6ApbaXAiKciEOM
	 E9iDqcmNGRS26CQxX1/wqkhV1eDoXIhsfMV4KQWPUezduWTDi/6ZAI0oToDDwqGsKU
	 TqX+GOiORqMEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B01BD40596;
	Tue, 29 Dec 2026 22:20:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 593CA3F3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:20:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4A8F2401D8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:20:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wGOqtd-3UYfJ for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 22:20:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C291440087
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C291440087
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:20:08 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 745341A1CA8;
 Tue, 29 Dec 2026 22:20:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 39E9A604CB;
 Tue, 29 Dec 2026 22:20:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 36A7411550051; Tue, 29 Dec 2026 23:19:59 +0100 (CET)
Date: Tue, 29 Dec 2026 23:19:59 +0100
To: John Ernberg <j@j-ernberg.se>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>, 
 Joseph Kogut <joseph.kogut@gmail.com>, Romain Naour <romain.naour@gmail.com>, 
 Adam Ford <aford173@gmail.com>
Message-ID: <azQxx8cTF9OfMWEW@windsurf>
References: <20261229214816.576530-1-j@j-ernberg.se>
 <20261229214816.576530-3-j@j-ernberg.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229214816.576530-3-j@j-ernberg.se>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/2] package/libglvnd: Drop the package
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

Hello,

On Tue, Dec 29, 2026 at 10:48:16PM +0100, John Ernberg wrote:
> Enabling the package as a LIBGL source will cause build failures in
> xserver and xwayland, with the following errors:
> 
>     configure: error: Package requirements (fixesproto >= 6.0
>     damageproto >= 1.1 xcmiscproto >= 1.2.0 xtrans >= 1.3.5 bigreqsproto
>     >= 1.1.0 xproto >= 7.0.31 randrproto >= 1.6.0 renderproto >= 0.11
>     xextproto >= 7.2.99.901 inputproto >= 2.3.99.1 kbproto >= 1.0.3
>     fontsproto >= 2.1.3 pixman-1 >= 0.27.2 videoproto recordproto >=
>     1.13.99.1 resourceproto >= 1.2.0 xf86driproto >= 2.1.0 glproto >=
>     1.4.17 dri >= 7.8.0 dri3proto presentproto >= 1.2 xineramaproto
>     xkbfile  pixman-1 >= 0.27.2 xfont2 >= 2.0.0 xau xshmfence >= 1.1
>     xdmcp) were not met:
> 
>     Package 'dri' not found
> 
>     Consider adjusting the PKG_CONFIG_PATH environment variable if you
>     installed software in a non-standard prefix.
> 
> and for xwayland:
> 
>     ERROR: Dependency "dri" not found
> 
> Since the package is not integrated correctly and doesn't have any real
> use in buildroot due to mesa3d being the only provider, the package is
> removed.
> 
> Suggested-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com> [1]
> Cc: Adam Ford <aford173@gmail.com>
> Link: https://lore.kernel.org/buildroot/atYLM_NKiCwSpJSU@windsurf/ [1]
> Signed-off-by: John Ernberg <j@j-ernberg.se>

Thanks for putting this together.

For the record: I support this removal. We haven't added any other
OpenGL provider compatible with libglvnd since it was introduced, it
adds complexity and doesn't actually work well.

So unless anybody objects, I'll merge this removal, but I'll leave a
few days before doing that.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
