Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D638606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 17:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PgCd6R9y
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6BAA560A9C;
	Wed, 23 Dec 2026 17:51:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rfz0i4bJlhQ8; Wed, 23 Dec 2026 17:51:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8272160AD6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798048300;
	b=IgJaQdFQSGMwL8WmMxI/2ocYdUAwe53tAteOuBw7E1wVjSDaJ5xDwikeUMjSqAkLB007
	 HeGw3qThvofLNONrQELUmhVXOojHgESQMCvritCOdLlGVHgzQp3K++LcnrfrvMj4e9+MU
	 pS6sy+4QDHCYfLg9wpuKbRCghFSrIXVPFinyouh4lh6N7a6UljNmC1rANFB/4btl8KeYA
	 dBloj+KDVhRjASzApg4OOkx2i5EmEXWwu6uH2nleUfdurpTEZ/1Ri1LDlv/8uPSLz2cpK
	 qmGwzfTgFvkklmSi5lQw130NUDn7IVRoxvb51TBVak9X/Hjvh0dPHH8jS7MtXZXJ5Yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798048300;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JwHJNU8LUhRgtS0dPgu+HHNp10rd3Vj8AXnp3ykBFLc=;
	b=Or2Iz7TCqFnaDPzu1DRFFz5i69qVWqEevFDJOQSXQKeSF6h5wjcdMaUlIQLdwGA93gc1
	 ShonP39YFsS1QXnxPVj9CnrjIFiag+RVua+6EPS5sOcndWx7Ce8APE7U4twjQ2jD3y2z6
	 kYa3dmDZzNA/aukMpgsoGJlwq31Hs3XpZq7RkYKc36sVsSm+58LX4tInlX0EWZWx4WN05
	 u8wDkpJpfWy8pWO8+Xk3dXHYyW0mjUj+gl4Qt3SNvN/6MwsNz1qIoZimr8zvcwMRprEim
	 ZHM086OGd7kgSPU2JGW6EsSxvpFMso3bWG1ZH2GXFuXA8WjTCz8stxU5rNXSW8JVNSQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798048300;
	bh=JwHJNU8LUhRgtS0dPgu+HHNp10rd3Vj8AXnp3ykBFLc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=PgCd6R9yyxwwkoS6DJOxat2yveV89g1HeWWSxzBs0RariPRrrfrlveaGYJTAnx+LV
	 8PgoYQwCUwDs+edsDBwgJ7jmdMYw9ttESW3KCsmsJnbHbL890o1xWhGZbr0vJm7dgF
	 mkOJTG3CY+TkKG5E290I8QZzt1KFxajwbJ3JW+TOJn0T9FihkgwLUxw3FB7rkS7x1k
	 sl2d5F73NASsRZq7W3MRmB2sTr+o0gj5R6JGcoyMX0f4W7Q3gL1w0L122tA0J34m0i
	 G4d7X8f/JTlYsXEHcmCe2xJULXA99Y8NXd8mXOLY2DXdZ4rJyrXzDpTjCuhjWcLeRM
	 2wEV0GoMoNK4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8272160AD6;
	Wed, 23 Dec 2026 17:51:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A8172A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 17:51:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 87FA760AD6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 17:51:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rSkxiIrXb5x9 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 17:51:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D6A2C60A9C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D6A2C60A9C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 17:51:34 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 80C1C1A1BCA;
 Wed, 23 Dec 2026 17:51:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 4D77D6088F;
 Wed, 23 Dec 2026 17:51:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8A2DD103C104B; Wed, 23 Dec 2026 18:51:27 +0100 (CET)
Date: Wed, 23 Dec 2026 18:51:27 +0100
To: Julien Olivain <ju.o@free.fr>
Cc: buildroot@buildroot.org
Message-ID: <aywKGalaq28KmGeJ@windsurf>
References: <20261220121318.348063-1-ju.o@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261220121318.348063-1-ju.o@free.fr>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] support/testing: minisign: new runtime
 test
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

On Sun, Dec 20, 2026 at 01:13:18PM +0100, Julien Olivain via buildroot wrote:
> Signed-off-by: Julien Olivain <ju.o@free.fr>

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
