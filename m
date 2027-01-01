Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CCC606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 17:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bNW7DlTw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4F18C4074A;
	Fri,  1 Jan 2027 17:56:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gLhN2rJ1040w; Fri,  1 Jan 2027 17:56:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6F2A640756
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826198;
	b=ZKcoOarEpu8L9ubR3eobtXsrFY3nqqitQHp45UcKZnD0djDFU1e8cAhxqp+1F6eaM73J
	 hubVK5GzHCQ0EZBY2aVUmEzDBYYtmcY6BMXzKX5QZ/Aacl7jrxHV7ij+l64pdWhizboxY
	 2uixEzBgTZu5c4bInKyIdLpC3QjT84iTNaHvuLQxWkn+DN8MpXVqGOIPTRgLD+pMUoM37
	 PMoVU2XWwqnTohS2LFoZMnxOIz07Vf0ak4h3lDl18zFLsnx5o/hlOXKDOwLXir75PHuwu
	 5WJ+txoXp+6KtGC14BiA0QrKkAxm60+LcXgXpuvAhe3Zd2TqxYs4f8nzYay4WuvYxvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826198;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QMJjQgZygS/JK9fzaAyng25ElBwW94vL3IR6Vp1tnX8=;
	b=bvbYfj+66ka4uh+5u9BwBIBUPj1nMgkXwRcE0qXvUdw4Ae188ed643oH4GBQauM8ZIeb
	 9/7ilOk4bbLPgfFoDsCq0DbGFgPst15AVV9j6r8OguFSW7hvTpOahzbpBiulhmVtD93DH
	 Fl45BdH1SjEBOHQqb0Kyr3BqK1RhW3VaBtwZuMaWAjObCAVmTGRAYru4H7cdepTQ0sghE
	 MNeUocPM4w8y9gpvCaEwzxK5iid70WazHXWbqSDUa9K8LOqdviXL97oY8Hsh+dRW5tCle
	 aDwW6MYCgha5HsHz+GnghlAG4TbSMow6DIT5EF538Yhhvc8tWHo2QhrgDedl+ei85tw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826198;
	bh=QMJjQgZygS/JK9fzaAyng25ElBwW94vL3IR6Vp1tnX8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=bNW7DlTw90zZATLxZFqrYFzeOtAfC/mpgep15A/eJHvYUA3PAxldjvnAMlTBrmvmV
	 aWEJAGElZED8y6Whf3SrRcHlN3bKy0zj4MeFImQ7vOAMLvr1bulKuE6zranPsF6Bkx
	 jkHnpt1ED2S+uFwjSFBM/9cw0vc0K5cG1A02XFSVDF43U/mvyHgmhKB5HFsBNhP2Yz
	 /RXI2ydMzVIk0SYwvKkD+TkKBtcDO0+wuhNR/rwuhGG6Qogr+wRzHhNEXszh0EOwgV
	 SGH2+/BUtRwpIa7GzwreBAxnEGk7+FsFBFufccyLvMM95YFb0yjOe4Od9l3Tjft8Eq
	 /3P4zyn/s8IWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F2A640756;
	Fri,  1 Jan 2027 17:56:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DEC123C4
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:56:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D047040756
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:56:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 19Bsuw-BN-o0 for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 17:56:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 055794074A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 055794074A
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:56:34 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 3BAA51A03C9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:56:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 10ECA608D0;
 Fri,  1 Jan 2027 17:56:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A48DA11550051; Fri, 01 Jan 2027 18:56:31 +0100 (CET)
Date: Fri, 1 Jan 2027 18:56:30 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Gary Bisson <bisson.gary@gmail.com>
Message-ID: <azfoyjsEHKI2wHs8@windsurf>
References: <20261116104924.2536496-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261116104924.2536496-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/mfgtools: remove package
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

On Mon, Nov 16, 2026 at 11:49:24AM +0100, Yegor Yefremov via buildroot wrote:
> mfgtools packages version 0.02 from 2017, the old Linux port of the
> NXP manufacturing tool. Upstream has replaced it with uuu (Universal
> Update Utility), which now lives on the master branch of the same
> repository and is already packaged in Buildroot as host-uuu. The old
> code is only left in the linux branch, last changed in 2018.
> 
> It now fails to build with CMake 4, as it requires CMake 2.6:
> 
>   CMake Error at CMakeLists.txt:4 (cmake_minimum_required):
>     Compatibility with CMake < 3.5 has been removed from CMake.
> 
> Rather than patching dead code, remove the package and point users to
> host-uuu.
> 
> Fixes:
> https://autobuild.buildroot.org/results/852dda9b63d1a1bda489844159654551a641dee4
> 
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
