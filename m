Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323C1606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 10:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RsYuYNmb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F09204024B;
	Mon, 28 Dec 2026 10:23:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rf8RjcthMkhk; Mon, 28 Dec 2026 10:23:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 31AE140520
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798453389;
	b=dKkmHeom9/gdCTPcHUyQZ9WTxLTYzbYIL/x12MiwEiJ2cyzBRUk3UYDgN4KWqmdfghug
	 eJen1gOyOrFxdI9ZZV+OLyK64t/zc05ETsdjn1q5raSRHtwANeHtnJIlRmLG4+GtkkNqD
	 teEEhlPj5are7ebQlCNHZZKflbNz56PgRKouNX5Xlnw6XQ4GaOxgxfB1TtELJEnaZTV4/
	 cEoslVshli6H1KF9sqxeWbNwe0G4JwSod2M8nepwio00MFCaFWK49+tabBasa8ZmhE35p
	 mGrGQua258EJZ9w/i4ER4vqqnS/CsDXCh4xMEb/xa1qVqKfeN1hYAon9/ekrjoFRkow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798453389;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=foPf8SnN6QvBX8EC90j8O39qrUClmWWubpDGP2g8Oi0=;
	b=XwoQU4DhiGGC+W1WIlH3fWj/zdOaKytoP2db1mnjoG5RoCgQY1DQlfc5XXOljRURLnF+
	 no1AiZrkJKuAsrHVBOmTMn1JVOqYsd/U+V6hWwG6LqoI1ssm5wLGAdDNF6MQUwXZ20PE/
	 9qo3+DLvLRFESSm3jBmTtzcpUdauDqwdwhZYZodIf8QCjDLS1a9ioXyG9aUt/FXsa3rJW
	 AiPdeTnpJaJYbYhuzs6GQUhoNDcuh7zX4ks/gMSbyAxHj3w+vI1q1AQyQDnzE0ECDEbQk
	 Sp0x21QRuo4C0NiX/88NrEB99IBhqEVtOUIugNSA7tiaSTWS8Tf8Pff9FkFVbQFWQWQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798453389;
	bh=foPf8SnN6QvBX8EC90j8O39qrUClmWWubpDGP2g8Oi0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=RsYuYNmbcTTdAk87LL1Oyg7i+r4np9RXi6n1BU1cxhk0Tu/lxMj/uzV3XfX93nUMp
	 QXF2wvudD0LLzGl+w4bV4tgyfGUs3hPJkXr+TikbWbqtdSirZkYsYffGazb8iaGItM
	 6mcaZldjNNLVcD8e8dR0AREgrNex+Za8+3oIm2zj06FWNvmNt9eZpQR81Si2wc0r2F
	 F9/9YKKDpel1N+SeOyh/6Yz3ULnJdBY1PE1zaLAD9bileD+VAXoW6K19n7mlZdsvYD
	 KBT6gejflvrJpdV9tX6l03tWz9NSr+fwVm0Ehx1gblHgFgqYKGQyPgO/AU8nWDqja7
	 0HWj142c5r5ow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 31AE140520;
	Mon, 28 Dec 2026 10:23:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E52931A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:23:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D657080851
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:23:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bpj9OpD0_Rgl for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 10:23:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E04248083F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E04248083F
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:23:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id EB0671A1C77
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:23:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BFFE460776;
 Mon, 28 Dec 2026 10:23:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9243111550051; Mon, 28 Dec 2026 11:23:03 +0100 (CET)
Date: Mon, 28 Dec 2026 11:22:54 +0100
To: Fengwei Tan <tfx2001@outlook.com>
Cc: buildroot@buildroot.org
Message-ID: <azI4eGYNuwSJZMSs@windsurf>
References: <SY8P300MB0041A70A5BB1061455A75500B522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <SY8P300MB0041A70A5BB1061455A75500B522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] package/gstreamer1/gst1-interpipe:
 change download method to wget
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

On Mon, Dec 28, 2026 at 06:00:29PM +0800, Fengwei Tan wrote:
> Since we have switched this package to Meson build in 53d2cbba16d6
> ("package/gst1-interpipe: change to meson build"), the common/
> submodule, which is only used by autotools, is no longer needed.
> 
> Signed-off-by: Fengwei Tan <tfx2001@outlook.com>

Series applied to master, thanks!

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
