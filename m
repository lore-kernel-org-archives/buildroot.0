Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396E8606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lRmmS3K1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 13B2280B1B;
	Mon, 28 Dec 2026 09:30:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LG6TC2JttunM; Mon, 28 Dec 2026 09:30:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2AF5E8063F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450203;
	b=GDyiXYqhInqqMSP9+jPmYX6VuxSPMDj71xGIHy007KXV8lQI2RYqMyeixKy60OOihjRS
	 8B1e4GLCGl5rC3cR2UbSe4ZUKssn2HdFB323AxaFjEhwKRn7ab/Aho8IBgYMMAxfi/AWx
	 AM3eMswx/StloXDFJRn5Z/gddnaQTrjjb8IATHB2rXskeVnYcf00sSLtvyxxA5q38kEPC
	 69K7fj+308yjQc2Tajxv9BDjDumvwduJnrhXU5f99833keyB1SdVoAEdr/go6/qTRMyeX
	 Q7UDPFlIwNba9JNDtou2iH3i6KCCQND0CNRIbthaK3zKeaSjG8YnXC4cLMtFVmEzikA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450203;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=m4tPJ5FHZ9x9tiwlAEtzZQz+8Q7i7u2KbWCTc+1dUs0=;
	b=B9ovnbYHOUEqPJgdJYkgIiVfkmIzcTUw7Xf81tEDU6PM6D01AZIn3XOYCvHTM/ftBoFa
	 MALHS1OKZDuqHuFrqeaoYCZh+N5NoenbB4OeKadTaFDyNHONAatI2iNSfe4CADprPzZ10
	 XwCQpQVDmISEZfENh/X6Wly/W6pwP8D8P5ogkewOvlU6izi74xsqF6GIsLrNXRVGgvA0I
	 1WgjZrHoV1kuhBr9O1E2MsHq4Y5TeDELCSMdm1HfWYVkz8OfGE2egPX/1irbaMcPkMRO0
	 E0EN57IMLaQJ7+VLxepZUHv8y1lvuvBYApxZYhhZJ5pkeiTRfkmaOCZzPYfzLDF1Vdg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798450203;
	bh=m4tPJ5FHZ9x9tiwlAEtzZQz+8Q7i7u2KbWCTc+1dUs0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=lRmmS3K1EQRbZEpJ0g/X6N+8UvPhby3OjTl4hU+5A/ovTJsDTmiFKddowdxtfmwK7
	 GT0r8Y9gK4Lfvj7Mlw0bXyNTaL0AqYakanEva6RIvrYDdRxzqoz3U7kjSzPnzWe587
	 WS6aTdXwks9bbwZrBrHCPJ9xu2alE0PPB6mfZizm/eICFSVzsRqSDJZE4GFap2bsga
	 P0p4IvL4N7wX/3c5uvJrCI23lOUf/RYEzASbKOxeK1UQGwPBZyq3AJrNlUjief4t2/
	 G6b9OzixXU5hWpyyK1HEphprbRHMjtyzC+grlGvggPYE2VS3qRXSRBZgUQs2ZUenKT
	 Y2VxcJo1tDzEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2AF5E8063F;
	Mon, 28 Dec 2026 09:30:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 06DC343
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:30:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EC2BE405C0
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:30:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id klyMbsjEzm42 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:30:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EB82E4052D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EB82E4052D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:30:00 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 98A83C12D59;
 Mon, 28 Dec 2026 09:29:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B8E2B60776;
 Mon, 28 Dec 2026 09:29:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CCF6511550070; Mon, 28 Dec 2026 10:29:56 +0100 (CET)
Date: Mon, 28 Dec 2026 10:29:54 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Adrian Perez de Castro <aperez@igalia.com>
Message-ID: <azIr9KgTEidowW69@windsurf>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
 <20261225153608.1475408-7-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225153608.1475408-7-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 07/10] package/libdex: fix build on MIPS
 with uClibc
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

On Fri, Dec 25, 2026 at 04:36:01PM +0100, Giulio Benetti wrote:
> On MIPS, libdex skips its bundled ucontext definitions when ucontext.h
> exists, but does not include that header. With uClibc this leaves
> ucontext_t undefined.
> 
> Use the system header when available and only provide local declarations
> with the bundled implementation.
> 
> Fixes:
> https://autobuild.buildroot.org/results/a7ce67e98c4228be873db3bf16528e6998708ef8
> 
> Fixes: 70319b47f646 ("package/libdex: new package")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

I'm not really sure to understand what's going on in this patch, and
most likely the right way would have been to use meson.build
checks. But oh well, upstream has merged your patch as-is, so I
applied to Buildroot. Thanks!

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
