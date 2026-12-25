Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D026E606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pEli0846
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AD8DC60662;
	Fri, 25 Dec 2026 14:35:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UrKB8GEVD_TZ; Fri, 25 Dec 2026 14:35:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D498660659
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209326;
	b=Pjwbpy6/RaAOJDcfmmL9qKv0OE4r659Q5buEqTi84ks85c3lPHeRMB4VT9MuF1QjH1N+
	 aw9kYxo2t7ZAJbz6RLcItMbx4LgqwrmZyPM8YWDgyombwCwcbsecN3VYv0Og5/ABUJN3w
	 JXj0FYIEpF+0u6DflZVHFSG6DBtnQT+o/V2Ofb5/Zu8/FRsWOfHsul7JLMBS0/IU9089U
	 P6uDHBnYQ0ko1aj5LyvviC/I4OlFZ2626w1tA1Br59m0FvBci58hJKLcFQsr6cDtAei2o
	 Ofhy22ixUzTJcYbWrzCnbgtacDAUNODjnQCHRUVuUnbhdC6/r7oaV4wOJ0l4zs3SIQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209326;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=X74eEaSJSL2h2jHIMfeWFAS3Wf+EPuNki/vmWtFaCvM=;
	b=CW19ulr0gTQNuy5Ge+YG1YEXD/4b2lee/qMnAHpR6V1wnAeaxHey77qTZVzlpaeMhWKo
	 Hn1FgQPtAU1dwl6/Uz40OhsCP8O56nPN/APhXJxw5nOz2JlLgAl34j+J8w239bpaCV9hY
	 M0nLZNrGQfuMjSfp6phPX/gS206H4IR+oo1YSHou77j6x4bh+wzRH4tdr9Hkf7c+//UIR
	 TpHyU5ZyxlvdUiT5HWvNHmYtZhNu0SJ6u5q3T1RoiQ8Ubua3sBZJh3ln8wf0EoNpb2i9w
	 a4tgJuZh9XbbPwhooJNC4oswSxkInhGZT4F3G2UFpT16bAwStGZWJSihh7RFl4nuucA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798209325;
	bh=X74eEaSJSL2h2jHIMfeWFAS3Wf+EPuNki/vmWtFaCvM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=pEli0846Vn37uOStN6foED7Q3mkEr2hCnlVEIa3+BPc8O0pe/xc1s52jKBRrv7HG6
	 pHDjkNyoPdKJCNm2XrmOGyLgx/VrWPXY2iFFBgYJbQX6/IIs5p3NdiPN0qQWNUpgE9
	 VVQxcwuVDbIAYe+HybDeflVHnnDCQuoVG7kVLuCdocUlLcQe3vlLsMrzDJEOiLJV8E
	 Op2c/gwN8xSXx0A/S7TtD5a7TG3xVf+C1Hoc61GieaJI84JEG8XZvZkDmwssY6zna8
	 iMJ95JEYJ9EK100Jidsyu9T3vJwj2KmiEgNE4jWBrhtn9a6dJW/B4BNjxcIMcTWU/y
	 nEX5+5J+4GPRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D498660659;
	Fri, 25 Dec 2026 14:35:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D751266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:35:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1F518400E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:35:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SEgCXn_-lsNP for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:35:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3338040079
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3338040079
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:35:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 3EE224E41AB8;
 Fri, 25 Dec 2026 14:35:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id EAA70602EC;
 Fri, 25 Dec 2026 14:35:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E2B4B11550051; Fri, 25 Dec 2026 15:35:19 +0100 (CET)
Date: Fri, 25 Dec 2026 15:35:19 +0100
To: Michael Nosthoff <buildroot@heine.tech>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <ay5_I3D-TO_qUiOD@windsurf>
References: <20261222071252.2129821-2-buildroot@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222071252.2129821-2-buildroot@heine.tech>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/{python-}protobuf: bump to
 version 37.1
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 08:12:52AM +0100, Michael Nosthoff via buildroot wrote:
> changelog:
> https://github.com/protocolbuffers/protobuf/releases/tag/v37.1
> https://github.com/protocolbuffers/protobuf/releases/tag/v37.0
> 
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
> 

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
