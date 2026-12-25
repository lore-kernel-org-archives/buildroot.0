Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40012606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 23:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=in7ZxW3a
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0E6B580B5F;
	Fri, 25 Dec 2026 23:02:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TBz6XhM85cMk; Fri, 25 Dec 2026 23:02:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 591AA80C66
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798239766;
	b=mwH9IxElNWD16XMO4wjjyu5DjqZks+KBdUVteuP1KElVqP4tzOSRuBdGFQtwkCnT2zLR
	 EhgqmSllqD9QUu+0g8MH10Cwo2iyQPY8WzlMR/qaz3mYUmNjCulqT9kKtPXIYK3YAKPtf
	 eFfN5HGeHB4KVZZaAagkUqw0WiPHAmtxbirbD74SVZqzcV+fHtKZ5JMEB2MltXlC4scKe
	 1yYGs4wGngo6JEU8w+Kp/CJvxVR7mfmSUNY+IFLrs2ajkIzen1Nv9TuO8iAx3D06o2+sU
	 M2XzuwTBdSh9+M5UsmRpufrJ+BBhQTX9YrA4b20iCowacdLNGwERmoiAp4F2C/ihDWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798239766;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=cFaHfhrmjp/AuZKnrlQr+iqeN+HvLFiVJZ22eOW7Yzo=;
	b=EWqXqXJlZDzxNo8HPapERjJIMO8ZbYmtxeG3VdtwI+njyxr8MmP7nldbvvcLCT6/ppV+
	 fRfx6cA1sUCEV2ew2HCmNd3/ZqcLOuFgdGBlIjfhiNs5U6D+zoL1TxPRtEUopfE001GXz
	 pUYkhr6QUmbj7h9h3SK3s4xFXW7IsX0r8habl1vgpztKV6gJq4eB0anCWdcAzDVQGXWt5
	 QOYMnRYeOLRVFAe32bmYmnIeZ43Jxqo/mi9SRnYrYE8k492PjwqfgOhz/QJaNp29r+c3W
	 brDdgMwUGWItQhHF1gGc1iY9r5nFx/b+ev/u+DyFJeHXiu0W+sP+/NhtUIiwvQWAKUA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798239766;
	bh=cFaHfhrmjp/AuZKnrlQr+iqeN+HvLFiVJZ22eOW7Yzo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=in7ZxW3adQ4oDl5r10AVdVqU6FB1TweJorK5lzw4ZjaP7ZLbFx+RL4zUxJUfU5NFJ
	 hPqi+AYdA5dW9L/Ocn6Cxa6FQyGUyYGWEHxVZH346GkVJcZbS4v6IbATV9AqOwngG4
	 nnQbTG09ZB8ad3B7sDc6hk+L28eQ+qIXnSaetNNR/HwrhfJcxWgeDrQvVkAsaHFYuU
	 nSaXNGuWeLua1wsf8+iEDAZW1i4VCNpsmwJiYs/uxns4mSBJpI9PF0t5cYbj3T1bCt
	 12A4k0Jy9NgJLSQeALQit2P+4TWEY8tdcVWCln30VNtwQmT6z2uhnBeHdG77FxR7Br
	 vPbp4yVE8KvOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 591AA80C66;
	Fri, 25 Dec 2026 23:02:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9EA2D266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:02:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9109060651
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:02:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z3PoIxvGTRPg for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 23:02:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B78B760639
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B78B760639
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:02:42 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 4166BC0D63A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:02:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2C925602EC;
 Fri, 25 Dec 2026 23:02:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id EE98B11550051; Sat, 26 Dec 2026 00:02:38 +0100 (CET)
Date: Sat, 26 Dec 2026 00:02:37 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay72CgAJv8BOT7im@windsurf>
References: <20250820163921.1968030-1-angelo.compagnucci@gmail.com>
 <20261030091538.1773417-1-angelo.compagnucci@gmail.com>
 <20261030091538.1773417-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261030091538.1773417-2-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 1/5] package/pdfio: new package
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

On Fri, Oct 30, 2026 at 10:15:34AM +0100, Angelo Compagnucci wrote:
> PDFio is a simple C library for reading and writing PDF files, needed
> by libcupsfilters since version 2.2.0, where it replaces qpdf and
> Poppler.
> 
> zlib is mandatory, libpng is optional.
> 
> The CPE vendor is msweet, as in the NVD CPE dictionary.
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
