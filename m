Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3926606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AGXw+X9h
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 96A9A808A6;
	Mon, 28 Dec 2026 09:41:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IZdEow9JnD1N; Mon, 28 Dec 2026 09:41:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D7ED680B2E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450861;
	b=kXJZG9i3sW5PLwV40UVvZK+DaUkNNtgKlhBngK91X6VbPbLDebcRgq2pQZTpYM9buswv
	 mgFxXjx1tNGQgBfovU780/4X6zKzRRT1MWZZLfGXTqGRIt3cbREc2YCFF8Mehe00NTrMc
	 b2QbG6egUyLI18AJbqxQ/fqubMmwUi3erx/tBwqcga6rUzhItzNmL2JO0vk6XCZ30FlWK
	 Y9XMhwzepHwzZlDYkxUNHxIAFNDpRZ0mVdoiBpNmvIgKQpN7t5jIUP3kPJDsFIgTpyWhx
	 YFaAP08ThIzZAwraFwP/lFP+jTbIAeYdIKxo1L/vkkx24PE+Q9r4uV2pf1/ZFFtPARw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450861;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=1ErzdejK5LmD9vyI1jZj0vXHhlHKH6hnGFjzfvSPzp8=;
	b=iiV48Tx3PkG7aS5hrCDpgf71VYWhaE0636GbKKSC/j1qGRAYltLwSQV3N2BBNZoG9uUG
	 0+tL1Ah0oaUpbmsf3DHF9UzcsK4DYVxMs8sr6I2bOKciYQYfVDMbbNAbixXYPSbmzKXAS
	 nD5+2AfoPaL6Sw9kK4PjpG56Oh+EwJUHxXupMp3h9hTuf3m6AxPazKHB7cgQw0XJ6fTke
	 BQnyMefELPNxz7OHjpZqojb1zwvZoB/FMQAjNJJzvKOJTmxmoGI95wIbk0xUb/peVNXFC
	 DhatfiYu0VyYTY1Wo1VegqeXlGeEEMtP2eDHK+s+8/2eWzhSQRQyslJB2reV4AnQHLg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798450860;
	bh=1ErzdejK5LmD9vyI1jZj0vXHhlHKH6hnGFjzfvSPzp8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=AGXw+X9h+V6O3MMxsiUYyFy6QovlYCjUrV5V2Ipl+lcOMxNXMuDz9ewjlZLQ03Yor
	 S6PUaVHLqsuY5rF/T1ID8+SqTTKjkLe7ftqotyQmbkZa+g74Ygd/U/qvXRilOHIWwd
	 5zCZHcc5zTyVNZlUqGFfamrYEVTk698+8ft9G2pfU9pDcaMu7CLwcnEuzznGqJ8pVE
	 FqKc6eZ5b/sKdBhSnGRrGCmeNhB60ghhpf8Ab6iPbiGi83zgrkjK+5++pmjDjnHKo1
	 dEedPblSOqP/XdiCnmag5LYJTY0Y+CPhOAfKJab3ilqH4trkbjeauUfBehXdQPu+Zf
	 7HkS4l9/bAq6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D7ED680B2E;
	Mon, 28 Dec 2026 09:41:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CEDC51A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:40:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B49DB400CE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:40:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KyvfJ6bOUg5T for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:40:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C7A384008D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C7A384008D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:40:56 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id E066F1A1C77
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:40:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AC7E660776;
 Mon, 28 Dec 2026 09:40:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0E25711550051; Mon, 28 Dec 2026 10:40:52 +0100 (CET)
Date: Mon, 28 Dec 2026 10:40:51 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Jorik Devreese <jorik.devreese@barco.com>, 
 Thomas Devoogdt <thomas@devoogdt.com>
Message-ID: <azIunwpG0LIny5Ns@windsurf>
References: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
 <de4ab9ba346baaf83a8a5ec7804a6e4bf8a16713.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <de4ab9ba346baaf83a8a5ec7804a6e4bf8a16713.1798024579.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 4/9] package/sema-linux: fix build with
 Linux >= 7.2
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

On Wed, Dec 23, 2026 at 12:17:49PM +0100, Giulio Benetti wrote:
> Linux commit 079a028d6327 ("string: Remove strncpy() from the kernel")
> removed strncpy(), so the build fails:
> 
> driver/adl-bmc-nvmem-sec.c:266:41: error: implicit declaration of function 'strncpy' [-Wimplicit-function-declaration]
> 
> Add a patch to use memcpy() instead.
> 
> The patched file has CRLF line endings, so the patch would need them too,
> but they are easily lost when it's sent by e-mail, and then it doesn't
> apply. So convert the file to LF line endings before patching.
> 
> Fixes:
> https://autobuild.buildroot.org/results/ed6/ed6a0368a7b4b9f43f1cff19df84b37e559161e2/
> 
> Fixes: 562171bf8560 ("package/sema-linux: new package")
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
