Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0693E606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 18:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mbtK7k5v
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CE7A9605B1;
	Tue, 29 Dec 2026 18:27:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ItbO5cdHE0_0; Tue, 29 Dec 2026 18:27:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DD0CA6067D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798568820;
	b=JeaNWhslPwYuy3+sF7cuWj3KJtoRzXw82Pxhvo7egd/i/hgN3yxCOVsxSxChWAPA9BWL
	 tEZ+yjsA/gkCxWlcX36QW7EDL6ludYoHxB842N4zX/PC3htl52RMI1CPC6M4nMD9dhNbR
	 6LPHV2bazofIzXEzfppkHbUGF25uGu+FBZKNTyLYSKm5k4FnCk+IT/NCiMM3ELPuGatsn
	 JIZ2qc0vXp0fWFlMaJNGXT9XD3TtLP/vWNT3VPOfFQDNF+Ul0vxrwi64XmadQ+qJBp700
	 ZHGJJykP27nuP3HmCyyFHpLL1yxFQas1fFqFnAiWjKQUUk9WV0nV2KaetVWyU24b27w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798568820;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=wKF4bDfJxVPISnyc/krbOl1jvLZc+LGbaH/WXwi4srA=;
	b=bSoPHbvTfM+02/OAeHKk5ujBrR5G8kbyQJsKj6QibzfHC07ZWENNZddIqFSLBH7Le3j6
	 1q7BgcPpcvqfsSSNyBtztxBmtLZwRwYFWh/LNKElTG6KtOWDGWp0GLxIm2WCHur3lwRad
	 EZpFEBbZWuMNeZ30lbZuD71KjkgqO2Es4Hua9qHVCGF9jEZooGnNyYj67+NwPf8oJRI/4
	 cIs2ucI9wtZo05IyRZIeArj37MxxVzqmnJ8ZPmC1uBfR+7gX4laseyENbax9qaGPTmmLO
	 vczu90nxrLtpPy7dbQVjIWLCkOkwOQsC9HvwzKVpjC/vmVVlulHyJn5sIR3OrYBPChQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798568819;
	bh=wKF4bDfJxVPISnyc/krbOl1jvLZc+LGbaH/WXwi4srA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=mbtK7k5veX68cu0x8aAWdR5BsyEITye6GGc2zfwRMKVqznyWtTAOGrnq5UzvIrae1
	 B2QpScGT61ElBGCUjDvqEYHR23Eji4NBMQ0JfgW7VRzv8ivWax9KI2AuQGYWkKdc73
	 lKQtsUrSQBBC/VALMKrsx6SenGIE7w2160ZlvEj8V/uyc1ee3mfQK+r8itW5L2zNUd
	 KnOAmecLgPAP9wgnpRB9CDWGBMwOslADWqt6S4ZZLVgFGS3rN7HTpOwFmr1rn4J6WY
	 050b9PIxgR835lYfLxfPGIxK4oD2QQh6E1KEqeBuLOhe1Ls73AocLJh8R2nOlKshxl
	 RTIVS/l+lN/fw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD0CA6067D;
	Tue, 29 Dec 2026 18:26:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 345A243
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 18:26:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 19C7C806F2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 18:26:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IHsd3tRu5Hbs for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 18:26:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A7A16805F7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A7A16805F7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 18:26:55 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id E687D4E41B29;
 Tue, 29 Dec 2026 18:26:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AF481604CB;
 Tue, 29 Dec 2026 18:26:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 25BF811550077; Tue, 29 Dec 2026 19:26:49 +0100 (CET)
Date: Tue, 29 Dec 2026 19:26:48 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Dylan Bespalko <dylan.bespalko@gmail.com>
Message-ID: <azP7J7NWkNa0hTdA@windsurf>
References: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
 <20261229142250.562226-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229142250.562226-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v8 0/6] package/python-pyside6: new package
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 03:22:44PM +0100, Angelo Compagnucci wrote:

> Angelo Compagnucci (3):
>   package/python-matplotlib: support Qt6 display
>   support/testing: add python-matplotlib runtime test
>   support/testing: add python-matplotlib Qt6 runtime test
> 
> Dylan Bespalko (3):
>   package/python-shiboken6: new package
>   package/python-pyside6: new package
>   support/testing: add python-pyside6 runtime test

Series applied! I had some conflicts on "package/python-matplotlib:
support Qt6 display" due to the very recent bump of fontconfig that
added some additional "depends on" for Qt5/Qt6 fontconfig
support. Hopefully I didn't mess up the conflict resolution, don't
hesitate to have a look.

Thanks for helping pushing this through!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
