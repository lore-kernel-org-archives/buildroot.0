Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC78606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fFSDoRDa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 73847405D9;
	Sat, 26 Dec 2026 15:40:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O9LWTjt3RFD8; Sat, 26 Dec 2026 15:40:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 52D09405AA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299606;
	b=nEmFMbvcNUSEdmsyBgY+xUHfe8zJ6GB+q6VFt2Zl9c1kiL4Lq5mhdX7rW4EeFvdsyDuI
	 8I7nknUxjrwBUvG81vHfUX/aUAKaiON69UGooHlcGRR+nE3DMuO+f8T+DiTQyC6l42dcT
	 R7UjSabBiPj8Y1vgR43J/akGmrYky6pKgrFOCT9QbXBFWg+oJoRe2lZUM8mkGAsXbdzAC
	 mKAAKeGJCM8Sem3/DSzHH0CWkdHQKF/H1gQzwwWkoUczF97vqcDCJ4BUtW5f2CfCZzhsC
	 p+PVzNctgZhayg09axNpTaUb4K7r0NVTqZfH+c+Quh6+z8Fk0zhhXCPKonbnojHfAiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299606;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=bRCvA+bcxIv6eW76zevgwDuuM7ujuwF/7HuvtqAWnPA=;
	b=i4rmheyWFMpiNaGb8x0sn3/apjlA6W2UoRIJjEoqywWvS4ce9eg5rWHyg+oQfj9FfQJ9
	 BTftvwJRVHhVMbPvpVBp81VhO5LzwXuZqMt9ZH4W6WcULF4ftc6ovR6XOUxmqKqcnnfni
	 ceL9tZrkC0RgSqHnfjgEDHRQSeDeHlkMgsb/g1SHK4ZaTdTxPdZipcuJzAG5brHLmNNUa
	 reEjlZmFvQUxpPk08Fp4h7iLCC4v60/pTIQs/Y2t9SFdFUZMQfb2LHtDuMUuID34fM86z
	 VViHO/SdxiQNCS10hXilS/Agjj/XmLv12n1Fh5qBMmqkzopvYDgBnlgcbg9XN/2b+TQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299606;
	bh=bRCvA+bcxIv6eW76zevgwDuuM7ujuwF/7HuvtqAWnPA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fFSDoRDa/QD7d80J0hrGnuG1Anzaxel5cJpuSt/54daU5oIMStLWVpg743sMASV4k
	 CqAcyAjU2y3UqSB3z1riplM9CvzWAEPCTwbC63qgfGOus1T3VT6Ic4We8nLbunIIhb
	 RpzDAR3zeh9yKqj7vbH28NDLuGG9pS9lTDklICDrX/polb6mumyaHfAjvcU+u5I3tN
	 Xh5pdG8Cq/aoRiK1U8LoByon6Rd0VK8VtDEFvte7L/Kg7yp6S14HlSwOYIs1K4ETG2
	 sqZ9P1y2LUA288cDkZRYPvsNUb+wANWVoywbQLfyYXHu4n3gwg2/B2b5f8+xND0k0X
	 sCEDSDesCmeeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 52D09405AA;
	Sat, 26 Dec 2026 15:40:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FAD522B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:40:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1626480C5D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:40:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VM6aiEGnT4-0 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:40:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 13F2980A58
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 13F2980A58
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:40:02 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 34CC31A1C43
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:40:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 00B09608A6;
 Sat, 26 Dec 2026 15:40:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3331111550051; Sat, 26 Dec 2026 16:39:58 +0100 (CET)
Date: Sat, 26 Dec 2026 16:39:58 +0100
To: Waldemar Brodkorb <wbx@openadk.org>
Cc: buildroot@buildroot.org
Message-ID: <ay_fyR_Rx-9zEcks@windsurf>
References: <axQIsNujhDgiClBm@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axQIsNujhDgiClBm@waldemar-brodkorb.de>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/uclibc-ng-test: bump to latest git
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

On Sat, Dec 05, 2026 at 01:50:56PM +0100, Waldemar Brodkorb via buildroot wrote:
> Update to latest to fix some issues with musl/glibc builds.
> 
> Fixes:
>  - https://autobuild.buildroot.net/results/a4f/a4f42f5b413a042bdb0fe36e3dbe328c8bd53f14
> 
> Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>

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
