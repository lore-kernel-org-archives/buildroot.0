Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFC8606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 10:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VZluYzae
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9C903404F5;
	Wed, 30 Dec 2026 10:23:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yIhpnpAkjl4T; Wed, 30 Dec 2026 10:23:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B831C40500
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798626196;
	b=VqBHojSZz8BwBrVVCODF3nHCzO5ItTdcz+hhgBJZz8/xJhxqgTZ13QYFvkYS2UhRavQe
	 aC04y8tCsTvXKNhPPQdP/2IT9feOnYIw9c0bagR8q6bG+Laf639Ue/CDK7MxOhIU7Qy5+
	 jLqOETJZFToyN2uz7Q5503wCD7cFtlvHXq8q2KWJa2P49ftmkXDIwLOPB1IEYveTsN7Vf
	 9x7Blsy02eO6yei8c8Dv3EGO9ny2rtvZXR/tfkWxXkjofLYQDYBkxVWj9UfQ4kcgoxxll
	 1dw/xAlgId/e63x6z+oEt6AuxUirvYO8PDL556HaQH8iKCY4/1ZNkH91BY4Sv0pKyzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798626196;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=K2pygGcJE9mUePECEBDD7d9pwtf67FC7Kd45zbGaHHA=;
	b=AWetxe/v7bS2p1/66FeFNQji5HecHPkj41VhUOCR97aRcBLwSHOoaFP5WF+vJcCl+GNH
	 fcTCRgDf0eRmywL6JoHoVoIkcnG9MEVnMs1v++Tnh1RUYzfmvCyKDUqXDLDD/j5QOArad
	 Zk2hiTGfpjX+LlRGSjdmK6lOlHRzoOlC8L5W0M8WKElYQ+YAY5bMlE+sdAVc5JiBGq9pA
	 6MYHRaSD1FwomRAIBy3tzP1MzS3PoT0Zw8+x3v38hPHCAYxcpWAhnCWpDY2Fhm0CjQPBB
	 VCFLfYskGzZjbcs4qoQHLhf/55SdQGcJN1X1kZW7hSHcuLfZZj4iSuKDXzFLEAkKo1Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798626196;
	bh=K2pygGcJE9mUePECEBDD7d9pwtf67FC7Kd45zbGaHHA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=VZluYzaejp3PqHKAsv5KPGLNvP19CXFpxadhZZH39syOCKbGCHjRa7IJ9tdXFDcsj
	 hCcjziBSG2fJUvQ76wj9Xz/BG6/JKMf1FoBfbllv1rboKz+/afqbzIRopp8h0tbNtO
	 8XN7K9mSDpu0JxtuhyUqGCPLFiDyn7+U2gyx8zyUaSuIdKV9Dk+6CJ5TIgBk4S4Ufr
	 ugP/PL961g/1fd8kq1EVLui90+5E6tWQCrFSG3XR0E1rVsAXnXUC8TXoe6j1lzHC3J
	 p9IjHJra5ARQ55H2dV3naW2kh/6Q1yql9U1x0YO0RGWi71NBUruQdoxJ8dm7cx6N3I
	 /lFa6/k1K5Mtw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B831C40500;
	Wed, 30 Dec 2026 10:23:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B0763F3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:23:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6C9C840500
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:23:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6OfJ1dUUZx0r for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 10:23:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DDAAE404F5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DDAAE404F5
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:23:12 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 507791A1CB4;
 Wed, 30 Dec 2026 10:23:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 25A20604C9;
 Wed, 30 Dec 2026 10:23:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CBF321155006C; Wed, 30 Dec 2026 11:23:09 +0100 (CET)
Date: Wed, 30 Dec 2026 11:23:09 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <azTbioYsKnGHNOxj@windsurf>
References: <20261229231833.2073598-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229231833.2073598-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/python-wrapt: fix build without
 host-python-wheel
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

On Wed, Dec 30, 2026 at 12:18:33AM +0100, Yegor Yefremov wrote:
> Add a patch, submitted upstream, that drops wheel from the build
> requirements, as setuptools builds wheels on its own.
> 
> Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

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
