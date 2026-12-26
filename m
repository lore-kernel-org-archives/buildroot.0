Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D48B606A32A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mjT5BVvC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2249B80DE8;
	Sat, 26 Dec 2026 14:11:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rcIU5Y2X4jdN; Sat, 26 Dec 2026 14:11:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3996080DE1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294305;
	b=s/oH131GjRs8eSjEnQ1yTtXEv90XDgS8TcJBs9K3JRxD/t1nNqyPGcj89GR5Z5LS5BQM
	 BdAC1I7fvYAnzKM3r+JNTOEJYFJVA4x7bJOcDQu169JQxEP98tNhUu/tC4divAcVf5Ikg
	 ObXjdFcwyvy90sXCfw7Qvo9kQe5dTvrG6S+Bg1p3+3ovG3DZ2SefI3UAjOJcHuLq9Nj/T
	 Pzm/n+SMQ2Oq43PclhL9fhyMBXLDAtVkC+cYVUDqIg3CJ8LxVCyer3gsQzDTXWw+mPjCn
	 LMOLplqPD+PY/mCjZDURFTVAy5D3TYtE1m9IedFmQTk5vwoHTbes6DtXiP5vVVUh3Qg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294305;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=qYlLYFdOzQerOicLKX7biV7X7vIVcVgAO9GQRsBylCw=;
	b=Qw7mJ81dTuBLF2MDhS+nJRHg9v1F3OUPtoy+3LPe7htFZ6NAlRtqZIoKEb6rWOORgKgd
	 zEhC7zVAChQQg8MAjYDgaFHLNbelqUG+2jXYll+FiuqOeb4Ceky+Q1eUfMXmmbTJ4imBL
	 VhkiSAHxHdVt9u5KQM9aLGnH4PQA/asdqjrT0oEGOWzWFuNY0jgMBF2TGHpJTQAcPfIag
	 E2Y8uq/xbLv9/nxHA+wMV6NzSaAMxy9Dw8xOXhsU45WgDb1EKlpUG9KBe9jRn96p/Oufk
	 Hfp5gFy+5B5iTEtIgpulVSwzhWiBw3AMIRMErHYuWSrO94OIWc+l0g71yhONtWKt3gA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294305;
	bh=qYlLYFdOzQerOicLKX7biV7X7vIVcVgAO9GQRsBylCw=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=mjT5BVvCB2CLagQzhy9wTt8d9Rl3ZCBIMM0gupOqz5i3ai8226GaiBJ+XLZeCfmiy
	 /v7PZCUCI546PktM2ynCjwCYCmhgzuR7zOKif5HhsDLdIVbU6ccBiYkb9DAR8ba9mU
	 V/feLvyxTMYqEKkiKATGkysEy9+pINfG2noFYJ2K68b3DZphdYtiCT9SD9qYBTYEOQ
	 kVSu4KfbPWlbzEKOB7CBQzm2cGrHw5AqCJO+J7B/XfdYMJK1qnVjEWMYdBS/VWl4MW
	 yKBj+373vAnPBpt6403G2Ibvg450ZpPQCCKiZRtg0xlqB9/auW6i/6CNw2aocxszyr
	 ZegCd+I5aF9Ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3996080DE1;
	Sat, 26 Dec 2026 14:11:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AF48D2A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:11:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 94DA880DE1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:11:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TpFwDzeOrTGv for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:11:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B2B1180DD1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B2B1180DD1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:11:42 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id C4CF4C0D63E;
 Sat, 26 Dec 2026 14:11:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AD714608A6;
 Sat, 26 Dec 2026 14:11:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0F9DE11550051; Sat, 26 Dec 2026 15:11:37 +0100 (CET)
Date: Sat, 26 Dec 2026 15:11:37 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ay_K7-hlqbuYE_U6@windsurf>
References: <20261208144236.3354388-1-yegorslists@googlemail.com>
 <20261222170633.323279-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222170633.323279-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/libftdi1: fix python bindings on
 32-bit targets with CMake >= 4.1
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
Cc: Daniel Sangue <daniel.sangue@sangue.ch>, buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Tue, Dec 22, 2026 at 06:06:33PM +0100, Giulio Benetti wrote:

> I reproduced the failure with CMake 4.4.4 on master (b13b064aaa),
> using bootlin-armv7-glibc on x86_64 with Python 3.15.3. With your
> patch CMake picks up host/bin/python3 and the Python headers and
> library from the ARM sysroot. The build installs ftdi1.py and a
> 32-bit ARM _pyftdi1.so in /usr/lib/python3.15/site-packages.
> 
> One detail about the version range. The same configuration builds
> fine without the patch with both CMake 3.25.1 and 4.2.3.
> 
> libftdi requests CMake 3.15 and leaves CMP0190 unset. In CMake 4.2.3
> and 4.3.4, FindPython/Support.cmake sets _Python3_CROSSCOMPILING
> only with CMP0190 set to NEW. In 4.4.4 the combined Interpreter
> and Development lookup sets it even with the OLD behaviour, which
> triggers the pointer size check here.
> 
> Could you drop ">= 4.1" from the subject and the .mk comment and
> qualify the statement about 2026.05? A host running CMake 4.4 can
> expose the issue on an older branch too. The version Buildroot
> packages alone doesn't tell us which CMake was used.

Yegor, what do you think of this feedback? It seems legit to me, so
I'll mark the patch as Changes Requested. If you disagree, could you
reply and put the patch state back to New?

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
