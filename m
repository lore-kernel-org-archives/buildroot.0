Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFE2606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 10:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WhGI3kwv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4DA7C80B2E;
	Mon, 28 Dec 2026 10:34:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s_TAmrs2vzXn; Mon, 28 Dec 2026 10:34:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 78F3280ABB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798454062;
	b=o7U7JkrUyk3L68qK08nubJsohyZCA9+dHfLj12TJmOgMfdHGl8lDYq+DgjoVWNpKZwhl
	 UJApWi01mKiXrJYzGgkg/OkwS48m/XSLgbhEBOVdIhdgmqC8UOvAz0dAenRlXL8pSKCrk
	 vRQ5IGfyP0oqE3w57LyrJ2aLlUDlBLh/Xa+kDnT5F0IjNcX/xujL7V9+hZV9+7XE4jDjA
	 eIoBeWL1DawyBfvXEY/PWyPCYxeRI5x5yljDh+prREUDDuXnZXGPoRvcbKGtCm6hfl8Td
	 MNZV7ivtb0ssbOf9SRP7U2ymoaPtQ5AtXzKQwd5S74/i0EFCPZ5Hi4lgnt7Qnb6GE3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798454062;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZJRTZE1RDrnYVjanXKnORjG4FHFxNAbzI754rdIY+MA=;
	b=QFWr25THBmdg72t3u8HSJbP3+LtueaJ2ecRDnpciecGIjHQ0CJc6vPQZbsH3m5rLexGk
	 V1z4JvkR561cjPBjeVUYjZBG7HPtc5LNoN5PBQmRy77im9HyYXAzXDaitKSXe0R0xjdQ2
	 bXkoqku8NIs/jOEbM+to4YSSotwnijcxn5qf3oQ4o6dVgVAOP0+6V4a9Eb3oEA5kdeQz6
	 HRaVocYf3hdAM5XUGlRCRm8RZmGh85eHf8JiqJKINE8sgaQAHMD70eRwRqGQKzlzJCpPR
	 6I0Mi60vkE1f6YInRBXvXfDYTtrG1OBg9JDSAlkIe2xhn2Ney3m18X/I0gDfTf6Z6tQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798454062;
	bh=ZJRTZE1RDrnYVjanXKnORjG4FHFxNAbzI754rdIY+MA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WhGI3kwvSZkHa2gIM0G65LO/COidbCuVTv3y1rsYJdEYQCqc2WN/RckN80NrDsZTC
	 ICg1BXYPNcs8pG8iK1PjZVgTzRMrHdTD3MN9SBwwOJTXwB/S9JQcRoe+kD5IQ3bmnh
	 y5h4YmRmZCRtgO8DjbfLO8wxc0rD8868wU1KqwACQJi3IO8GXjcq7OxagLvKjhjbTE
	 4jW/sgbowvNNR5Tlf1eqsAHLiij6ZkION10wAIGwVF9shXiSAuIYxVxWt+O1oCos2c
	 GBGCKZIqdAHAxFvj0Rc0fRC00+yQgf5NQJefsM2LuZri0idOgOHhx9NfYSnsZko0Ti
	 hhtFmw3fmZCww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 78F3280ABB;
	Mon, 28 Dec 2026 10:34:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E374343
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:34:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C7C51605EC
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:34:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SdiooQDVZLzg for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 10:34:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EC463605D1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EC463605D1
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:34:19 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 1C07A1A1771;
 Mon, 28 Dec 2026 10:34:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E4BDD60776;
 Mon, 28 Dec 2026 10:34:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C58771155006C; Mon, 28 Dec 2026 11:34:16 +0100 (CET)
Date: Mon, 28 Dec 2026 11:34:14 +0100
To: Flaviu Nistor <flaviu.nistor@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azI7Inn1eZMQ90-K@windsurf>
References: <20261209135306.40377-1-flaviu.nistor@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209135306.40377-1-flaviu.nistor@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] support/testing: add cramjam test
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

On Wed, Dec 09, 2026 at 03:53:06PM +0200, Flaviu Nistor wrote:
> Add a simple test case that imports the module and does a simple
> compress decompress routine.
> 
> Signed-off-by: Flaviu Nistor <flaviu.nistor@gmail.com>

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
