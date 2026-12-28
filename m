Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F51606A683
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LcHguimW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A063805F7;
	Mon, 28 Dec 2026 09:26:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gxos5P0fV8qP; Mon, 28 Dec 2026 09:26:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 94C798065C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450012;
	b=WbM0oFm+8zm3jT7t6tzscsFl23tonJisMxDr+nh6vzCXMDteMmG/DLM9dfnML98RnRQV
	 7MawPj+s83hbDKv3VAfjCsK7YuhP187SRjaN+2Rfd1004qRKnogmlqUZ9zAtR2rTl5VQG
	 pXaxHTl8sq3770DB2VJ4WjNmFQ/73jHb2BR6mvZT8Xb1krLOiSplrjU2YFUfUW7qJaJVd
	 lMLUdDEvYsmZwjwzRXAnX2zq/3IT+vd4saCChGYAykchdNvw1wTXKFfDvKrMJ0CQsVZt3
	 PTLgS3dClKz5RtTC7sUzXn1ndQxraPnnzYY3bU6MU5kJ92N6nUfPQGHZjWMdLu2qZfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450012;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LJMbKjhLcYcwaYFaOsJaXx9FLsgFwXvmWzlh/JithuM=;
	b=hgBHuW6m7iFMBRo0sUk9NFJULDaIYT2luNjy7Q5K09TXlwGXCyUGZkaEmy4/taJWkbb7
	 p/5tIY74940tp/+iv/i6V1JwCvxSHnw17nqwFfVjr/y2zjICMZtQ1G/UperIwDvAYNaM9
	 rar1cBql3xz8pgTdtcIqu9Fj0B2lF1J81WX+KQSM9Q0SwakiiXv+dZhL4H3qKhdaN+WJW
	 B4AdxR+Da6L69GKkLdY5YuH9OJM/UO2QuS156UdKVKQepSOS8w5OcTK7ZdSHxiGUD8h6p
	 ft0kK/Tg9pdhngGOlFxCwQcDRAtZV7c7XEDKi7RjjyWIJ7S0W8ZMRJhVS1DNDgUg64A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798450012;
	bh=LJMbKjhLcYcwaYFaOsJaXx9FLsgFwXvmWzlh/JithuM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=LcHguimWMukMgCre66MJnuQa4A2rfue6akiltUrBEmYfmGKuPXlcSowOTyBkZNSCR
	 XAAIYVZQ9c+9tj2LUZlHqVBeSaojArq8CLBGYrhuCngcYnabEW28PMCl+zCDMRUq2U
	 fZdBSCV+GPEACwIuiBpL7XoMGzDtk7ZzXEVXki61LR9l2lIENe4IHDH90B06QngdrS
	 kvXGQj7wV5sgfIptJWvyI8+RPD5PhhF20arqwixnGZo/dqDkmbQDyYIIg9s/HRkjBQ
	 usyHJlYcwFbzpRNp8hZQ9UIp+bZxcknSjwhe9+wlWz+1pJU0eDWzOJoDkvkqbJNpM0
	 QJkp8VKOVuwhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 94C798065C;
	Mon, 28 Dec 2026 09:26:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D96043
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:26:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0274D805F7
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:26:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jzV10Eo2liXe for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:26:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 226CE8065C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 226CE8065C
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:26:47 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 39B914E41AFF;
 Mon, 28 Dec 2026 09:26:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0814860776;
 Mon, 28 Dec 2026 09:26:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 67F4C1155006C; Mon, 28 Dec 2026 10:26:44 +0100 (CET)
Date: Mon, 28 Dec 2026 10:26:43 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Daniel Price <daniel.price@gmail.com>, 
 Titouan Christophe <titouan.christophe@mind.be>
Message-ID: <azIrUG7sbq7u32w_@windsurf>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
 <20261225153608.1475408-6-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225153608.1475408-6-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 06/10] package/redis: skip building the test
 modules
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

On Fri, Dec 25, 2026 at 04:36:00PM +0100, Giulio Benetti wrote:
> Since Redis 8.4.0 the default target builds the test modules. Their
> Makefile calls ld directly, so on MIPS64 it tries to link N64 objects
> using the default N32 emulation.
> 
> Pass an empty TEST_MODULES list to both the build and install steps.
> These modules are only used by the Redis test suite and are not
> installed.
> 
> Fixes:
> https://autobuild.buildroot.org/results/b7322e8f5841d5b38aa526cdfda5ec26848fcd22
> 
> Fixes: 44eea720c035 ("package/redis: bump to v8.4.0")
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
