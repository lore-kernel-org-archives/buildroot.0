Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C1F606A326
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Npaxvmo9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 024CE406CE;
	Fri, 25 Dec 2026 22:07:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HFH3lbH2McCH; Fri, 25 Dec 2026 22:07:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2112940712
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798236463;
	b=DQeVmHe4N6cTfp2voSilbo9XBmYN++XFiLgnXVOvOrldMB1yWPfCKCZHNGM2mlmHqVYw
	 pGNao/TJ3FPanmu9GxAhszCuYCYW+MkbvXV3C09h19HLsLwN9NpTDQMU5RY/TGkomvQb2
	 ILjsAYHye/EYHTbAe3BHx8H5pmo5JGV3BYm9AQEZdGJV+kDaBWCYKDyMRWR7JkiHRAMVk
	 GQ3ZbNijMJvVtlIhudbZYD43gZ6EYxxLpa1T4GSTU4E/VJ+Am5W3ovATZPCsCgy47Ntpi
	 Hi78X9nzC4UqEVLs5y67KvFXRKtWhRCigit1ZMsICSCC+yxhJKIYnNSww+WT2Acj6YQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798236463;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JtsMwotDb05c70QyL/TLg2QQ90q9NbW1Q625AP1+AbA=;
	b=ARptLYww1Ew/r9Lqtj/nozMxCs3LgXIF686P9FV2G7mJocaXczHUVkUp8xbdjOBlGNRx
	 tMYGOy9fuBBve0Rp3fLR3wtwqYDf2HNHcjCuppQba04h62i75Z7FzTIMU+VhC0IBkp6kA
	 n4r6CzK8I4hGTE+NK85ZAk6vVdYHV6f0o24x21o2yej7aGdw3ixKbcvjQhC6Nw0TIiZUP
	 DpheixRe26goy9f0zekwYm+yYkTehnenoJo/wU5Ihxv91SuHWs26gQwi8ZykF1Z6C6x6B
	 +tXaRFqq2suvh3UNFOA0UpsXpiABzOtq0UwLF1Saty7fUQGYB+omfZrmlae7tTyJZuw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798236463;
	bh=JtsMwotDb05c70QyL/TLg2QQ90q9NbW1Q625AP1+AbA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Npaxvmo9KfIKY3tJlA9SMHVIwNMjsm0qMTSDi9epM5RGzMFu0+4KPyH0Ra+edh33B
	 ycwo+elzt8jmHJXKcLd7YOZXMpWrvtILgjz6njYRFkQPEtqKg9BGXLo55Y3PfdO0fE
	 npe60Ic/g8Suz9grfB3N6IN1WvuIKOonFs2JaZKOts2pjBQZuCen6pfSMV7JqHXz2Y
	 Hd8N2BhdU4Uqc2ELcEaVOqX8DUn+ynKMO6LOLvnukZypD0dEh1Ze1Nin1pfgdWL+sv
	 sitHGBC66a6NF2FfQ3CMm9TrAFcETfAV6IpOzowSrH8nQIxV2dVZPDayQAlQfvRS3D
	 z/wDMKhdXlCAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2112940712;
	Fri, 25 Dec 2026 22:07:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BCBC56C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:07:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AD13680CED
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:07:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id myHS_UX682BK for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:07:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D1CD480CC5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D1CD480CC5
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:07:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 64BABC0D617
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:07:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 57858602EC;
 Fri, 25 Dec 2026 22:07:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1A2C611550051; Fri, 25 Dec 2026 23:07:36 +0100 (CET)
Date: Fri, 25 Dec 2026 23:07:36 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Laurent Badel <laurentbadel@eaton.com>
Message-ID: <ay7pJA5Xsxk1SsH_@windsurf>
References: <20240206125833.10103-1-laurentbadel@eaton.com>
 <20261121222310.213127-1-angelo.compagnucci@gmail.com>
 <20261121222310.213127-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261121222310.213127-2-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 2/2] boot/mxs-bootlets: add support for
 zImage with appended DTB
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

On Sat, Nov 21, 2026 at 11:23:10PM +0100, Angelo Compagnucci wrote:
> From: Laurent Badel <laurentbadel@eaton.com>
> 
> When building a zImage with appended DTBs, buildroot creates copies of
> the zImage named zImage.$(LINUX_DTS_NAME). mxs-bootlets.mk does not
> take this into consideration and passes only the original zImage
> (without DTB appended) to elftosb to generate the SB file. Thus,
> make sure that the correct zImage files are used in this process.
> 
> Signed-off-by: Laurent Badel <laurentbadel@eaton.com>
> Co-authored-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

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
