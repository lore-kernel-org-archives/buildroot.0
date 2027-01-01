Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA07606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=O090gzG3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F44240782;
	Fri,  1 Jan 2027 18:10:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yVLqg_x3I0zI; Fri,  1 Jan 2027 18:10:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 939214066F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798827026;
	b=c7wt3XG9JPVqyfo/B49PELbT571Afm8wn9BGIncJPnsIEAkt0csTqQy9IDsCoWZh764E
	 q+TLENvw9eVGJQ1lip7pAlxT12EkQQG+rPb7zbOElJ1j/s3C/hMJCk3FzCv1FGLHKkGin
	 JjuLLAW/rkb0/ppy5gYFyTVfLp9oXL2GPjCYVEoKbECv9F3UiWr36m7n2HTfYtnpAsXWI
	 wmgdraxG6dSgRAI61w2HyBGXof8oqUhxXnilmJmdQdOUONFCfzmSw5pujlUMO+AbnVXJn
	 NsVlv64vQSwnlAdDyQKDhXL+daSlhXB5PFtZTt1woUj2jQGcul/8fsRpvw+qBr9kO6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827026;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=pqb1m4rUKcSEg0LOSqcEJTYh6KpL9fn3eY1zrkFDGSc=;
	b=k+u+SerX7P2fK6mLhjHM3HK5Jljd6yA6ah/d9S31tc2Cw6RMNt4MDQ5ZEKyMX/KCM96N
	 cKrna7wqYFIu/zqNihZrSb/i0Og35F9sb3vqMsz/OQ83n1EX0cajXPaa3I/iGBV8mSmsr
	 bzYhSeIZPg4nHY5YLyw13THl+6V/H8SpvVplBC25n+L4ERiNg0fWdXDoOVCPEP3ugbThd
	 OWwQ43cuSgKlSHzK8Z0fftMQ8VpU+6bzFcVXWJIqul5yeD7BCOoiUZvzLasxA5WaAWfhP
	 i39l5MyBWgTD24m4XkSobds5pvSlkw0bjcccX48dW0MAbEk8Zc2dZnOvdIe8NNMA0XQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798827026;
	bh=pqb1m4rUKcSEg0LOSqcEJTYh6KpL9fn3eY1zrkFDGSc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=O090gzG35HtZeXYrrMao5qzA4ofWDtgBohM7CRGiSttdX58m5sK9fyQtJo0ydZrVe
	 Y1D+eXpIvqvCLJ+WJo4veYwHQVFo7xciC5Vue3dp7LZdX10dMacUvrnu+46OU7x8Cv
	 nucshOwY7dXISKwydlyZVJISoZf91kpqXtuFuc4JApkrAxZh2Ebn5Pc7xGvnRN4zRU
	 jxKfUTELu4LdCDH38JHGmczz4EHnl7LNSlvTwr0uswWIsWIl3kqkTTyCh9H1HxjSTe
	 nlocHYiYOLSkKpwpbHdQ8hMh+fnKtBZ1dHoMgM0lNRiLeTsTj+2dmKjpMiKvXVRi8u
	 OPomMOx8O4elw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 939214066F;
	Fri,  1 Jan 2027 18:10:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A32A7960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:10:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 85F4280BE6
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:10:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QNxwLDanL_Ph for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:10:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B381280B7F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B381280B7F
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:10:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 65DC21A03C9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:10:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 26BE6608D0;
 Fri,  1 Jan 2027 18:10:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2AD6611550051; Fri, 01 Jan 2027 19:10:20 +0100 (CET)
Date: Fri, 1 Jan 2027 19:10:19 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
Message-ID: <azfsCHhHcJdfygos@windsurf>
References: <20270101103612.3084409-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20270101103612.3084409-1-bernd@kuhls.net>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/dtv-scan-tables: bump version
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jan 01, 2027 at 11:36:12AM +0100, Bernd Kuhls wrote:
> https://git.linuxtv.org/dtv-scan-tables.git/log/
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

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
