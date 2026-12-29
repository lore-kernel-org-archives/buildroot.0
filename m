Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7B5606A330
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 09:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=s2dPbVLl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E86C980A53;
	Tue, 29 Dec 2026 09:44:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gQT0eTgeWcSc; Tue, 29 Dec 2026 09:44:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1414680A80
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798537443;
	b=eIxBDeN/eyv3LlisCFn6zBv0Ae11TXgxf795JOp5KdwBLTcIBQi7Ai8fRybZTbpb4oak
	 sZEWmFFXsFA3/COQYl0/SFg8glbHJiGAAuwaMpzc3KaKNDycno1+uP3Rz5K3g/xBMT5Xv
	 t6k4MauSvBKrvjV1xEqHdoyxldAhAPaikZFHvQ8Wzt79oQYRmEVTpObLU4bq7kT4GOuB2
	 1UXTA9LqkIQ56extMo2hDij7DwsgYKMgo0Evf25yFB7Gt1mPXuo3NPQMoAsSDC+EhvtqY
	 xadxJLZlehLw2/+GtxaihCJgPePEFKmtttWT/dWbkdc9Fn2QpRUCCzhEFZeAy2Tddhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798537443;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QGd1D5vwfzqVUt3QhMzMnvlBplekYkB+824FhcRBvog=;
	b=ftyUBcMlnONzBT17NKwEGDZK2vRPNg9eGfuDxEsISk+16digj+7iP87ytchoxz0ztH+D
	 B0at5m2R3anVzbXHm9CTlPmYhO89HCvc1FYu18qbPUkQteHvaiuFWmZ+wx1ZMbbr3Ym5T
	 ys/+2MXWL2yXpfb/vrH9FPudmh2n6ROg2m/8xMAluk5/RWCF/2trf5z8tfGbwbkvwZ5rJ
	 2p/qTenne/2fMXNv5cHmnIpNXkJU0ToLX7yaBFbe+n7R1RgFrk/XLx5fp6QVj5iUDowQO
	 gCB7FoqDpEYJp1njIJXrjcy+Mv9eKb6oTTZKpjOTGklrc/6565MbZeGcpGty7yQM+Cg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798537443;
	bh=QGd1D5vwfzqVUt3QhMzMnvlBplekYkB+824FhcRBvog=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=s2dPbVLlWX6uykMQiQYc8L1dnaTrAdkiQzkanGG9BNSn4s+nQ9I4AAkGtLUVgYpjN
	 5H9uyH+Tg2scFG7YdVlNkCoC5wajw0lgHfS0lIdliDnFt9GEhEBDhUatpOy5sH8dzD
	 p5uEYHk4gdKS3yk4uSnf0qY+lWhXlhgcecJNoM6mBOcf12m8lib4gtx6FaDT++uGWc
	 yJOq6BZMZWQ6aV8cqU90EASTaFxw9qOFBratX9tTNcv4PHiBmP0Br0AB+IzlB1/oBI
	 dPBUxGfpGID3RwnjBzdvK4zZzX8VPRlUXM5GJSJXTwNK/2Uic1C4DG+2wvPCF5pcPC
	 wIjEKFxJY/lZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1414680A80;
	Tue, 29 Dec 2026 09:44:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 835001A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:44:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 750676068F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:44:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5NIlIyoSQIkp for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 09:44:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9AFC160672
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9AFC160672
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:43:57 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 8D03EC17B73
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:43:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1D4DB60772;
 Tue, 29 Dec 2026 09:43:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4BB1511550051; Tue, 29 Dec 2026 10:43:52 +0100 (CET)
Date: Tue, 29 Dec 2026 10:43:50 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org
Message-ID: <azOAvFJhmJJF8Up4@windsurf>
References: <20261212161336.2260154-1-buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261212161336.2260154-1-buildroot@bubu1.eu>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/tar: install rmt into /usr/libexec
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 05:13:35PM +0100, Marcus Hoffmann via buildroot wrote:
> Rmt is tar's remote magnetic tape server. By default it gets installed
> into $(libexecdir) which ends up as /libexec/ in buildroot. (Due to us
> passing --exec-prefix=/ because we want tar in /bin, not /usr/bin).
> 
> Use tar's documented configure variable to put it into the correct place
> in /usr/libexec.
> 
> From tar's configure --help:
>   DEFAULT_RMT_DIR
>     Define full file name of the directory where to install 'rmt'.
>     (default: $(libexecdir))
> 
> Fixes: https://gitlab.com/buildroot.org/buildroot/-/issues/13
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

Applied to master, thanks! That being said, is installing rmt really
useful in the context of Buildroot?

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
