Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10C4606A501
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 16:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=H5jCOC5I
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BC0496071A;
	Tue, 29 Dec 2026 16:22:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z79hsbPudUb4; Tue, 29 Dec 2026 16:22:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C45F4606D7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798561346;
	b=BaRBEjL7ZoOe1plvxcg0RhAGQ1ClCt72FstBaV4DHy9YopMPAo3A0AMr+kNE3vGi81ye
	 YWrej3Tk04LeInUXD4vzb07rJtHCDLQylp49dFCW9ozrYB+eKYukLecRExmfkeb3i1WKE
	 mJc5xIkv1HNwhuW8Ye7QR/yosIXTkcCVXWA7qtLChd0q1EpW0EU9O8/7z/XMPjQgsJBfc
	 ypsg3vxR+5v45X3SxnkQic01VCanQRHo4osR1uvdTJBTXPPOVPPcrw9nG09YFhpnA3oH4
	 rXzRoRaNodp3xfERZjeGR/GRpsGWN0B0IrbcvsowYBlH+hP3+peTtj3H3Kf9qiTzp4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561346;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lZ0DUX1HDw5sPnRXEd0gk1+Z7NIpH5LQ7gmt03MYAQ4=;
	b=qjyobmm7dnAMEkmAEgUD7/5lxc4qr89+yxQBqCt5GCRQnSKEwHSi5X9a6+tIvKf2/qlm
	 QAnT3m1SskkwjnYWkPyUYNnFSNH8uyiEA1luty0qmp5KXvEEdMllDHNtFYi4IsnawHdVB
	 DCHt3QniKllqjHnCFJXDBjQhh0LlP7gDtgu4Vl6MmKFspTpIxSNYuu45n/TcMGLDlsuYU
	 HNbqWaBOIxQrAKT+vN9iNcNBa8ZFmOMNAdcOBSIL2ZsCOq7KGsUdv13l8P+7e1iOaJOAV
	 c/UGh2j7oigdN8Bx+mHIvArkCx5VB9lNwwk78k0mAVC5aYLt1lBopsFyZKU0aCZvQ6w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798561346;
	bh=lZ0DUX1HDw5sPnRXEd0gk1+Z7NIpH5LQ7gmt03MYAQ4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=H5jCOC5IjoS/l80vDAvH9B1ONbI0y0bGOGn9nOXEA8rmQ22EMKVncfvbBnC6VpYqz
	 COv7fqXC4nnc3merGzAkDioAWthR5KcaqawQdudTTqHAc4N8N/UpHWlHLeSvPsZ+vZ
	 CKfgJfecwaDTJtbwK2MwzeXn242XlVyby3b+vZqNKoeWwMVhUKjzSa5BcRVJv1bpWL
	 V9+EQDgNDadmKueQXUf0OFDC1tZG7x3r1HMEQQ0CslXURhjpSL5P8p+riwgHhabsQ6
	 P57+TGENY0nBcoHNUCHtPcCCOxojlPOmTVsYUtsbTAckVstGEdgQmONTJFqYaOGufJ
	 D0/QjfmuQRuxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C45F4606D7;
	Tue, 29 Dec 2026 16:22:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C00F649E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:22:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A6010403B2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:22:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WTbzZkNu3QgW for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 16:22:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C37A840372
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C37A840372
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:22:24 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 954F44E41B27
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:22:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 64DFB60772;
 Tue, 29 Dec 2026 16:22:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8528C1155006D; Tue, 29 Dec 2026 17:22:21 +0100 (CET)
Date: Tue, 29 Dec 2026 17:22:20 +0100
To: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azPeN9j8UPJYWR5p@windsurf>
References: <20261229145736.578062-1-mr.zoltan.gyarmati@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229145736.578062-1-mr.zoltan.gyarmati@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] package/proj: bump to 9.9.1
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

On Tue, Dec 29, 2026 at 03:57:35PM +0100, Zoltan Gyarmati wrote:
> https://proj.org/en/stable/news.html#release-notes
> 
> Signed-off-by: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>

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
