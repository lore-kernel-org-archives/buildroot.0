Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF204606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kVZGD4fj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A69E5808D3;
	Fri, 25 Dec 2026 17:37:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aG4Ew0dFAIHx; Fri, 25 Dec 2026 17:37:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D90918096F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798220260;
	b=KfH9QzAPj/ailuT6+ZU/aMLqKP6jHf2dMqZzvLO2XKJSRhM7hRnSu/iu2Tp8xkOxW9uQ
	 GvrXg1jQ9bUZk5gZ5BK7xzrtltXIknT2YUJFiV0yRXd48w3zyqaL1ylo6SxEB4QmgZssv
	 AuMTNUcRz8qKy/Gv7vHQlaS7VHAyc41YimO9IMf6DUtf2tpQeaLQQYpfaHDP/MMC85+1M
	 4RbsLCVWM81k8l5B503JPEoEd0iXPP2tPyZIsQlZajBgsT7ZUYcvxNK1nEGhv/1EiTPEM
	 TW0/rzw9tepsdIh7KBBhfYyuEuxRkw5jKfs9JTJPrkTvYt2LPqZdgQAWWqOqhS60RYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220260;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=T8wcTg3vNy+gMwzk0BOKvtd0NdVnumLbf2ipdjAPZJo=;
	b=V/HsYRnAg5AsqxmOnLkfgYRCOTCtGciqSP2F2mtVpYtA7EkBOwHqC5JUcVSb01HNZXvn
	 6gOWxi9MUVVqhG+uG0N/KIuWG7hfmp5s1nSso/36gyboBOhSYihpQ8tfesPDYL8rcwF/H
	 vQrEy2aPY/iqMzGd6+fviIzBKOamURfjISXBwJuDj6KUfsJBTYwH5/x3tEfMVnk3PaTCF
	 NZHCWIEsxpQ65c6mV+20g00deRrRcm3N5byqJ8/2zNCmsd8axwlGoT+4oKJhWMH42xWgY
	 E/sQnz5o9wqdpqm/dWPbk1AK3cTbf0ErHW84ncBUA97HaPh+MLe4mP0J07+MoCs1xGA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798220259;
	bh=T8wcTg3vNy+gMwzk0BOKvtd0NdVnumLbf2ipdjAPZJo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kVZGD4fj2nqKwh5PucS1Wh2/LzPBMAVdaYts50d77Eu2cryXS2TiIB0gtQi1//KWg
	 svvPrcAjPAxKdwdMN17+JwcN6R5tvg99weFoDHyakg7LHgqNYAS6yP2xrySfjLDrZU
	 2LzMmvODG2M/evcZMYUB8ydYo4g/BlF3USoKMEnCN0FH2xyTXhy5KKKGQSJ/SwLg2l
	 qonSXBdveTGfckKb8XHmFThCeZHS94SiosPCOMh8MLBQywG+YVFnbypsasCF/MQwt1
	 bygGXLPxS19NueM6/V8cTDSm78atF9/2GzKHofEJLmJCHI/3zuIJVxmvTm34lqVNci
	 WPpNkzY2ID+HA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D90918096F;
	Fri, 25 Dec 2026 17:37:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AC21345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:37:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 101D98096F
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:37:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oxqZBSycu-8F for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:37:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 898C5808D3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 898C5808D3
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:37:35 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 1F6964E41ABC;
 Fri, 25 Dec 2026 17:37:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D47FB602EC;
 Fri, 25 Dec 2026 17:37:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BE8E511550051; Fri, 25 Dec 2026 18:37:31 +0100 (CET)
Date: Fri, 25 Dec 2026 18:37:30 +0100
To: Christian Hitz <christian@klarinett.li>
Cc: buildroot@buildroot.org, Christian Hitz <christian.hitz@bbv.ch>, 
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Jesse Van Gavere <jesseevg@gmail.com>
Message-ID: <ay6pvehK3XYcSvnG@windsurf>
References: <20260108101034.280787-1-christian@klarinett.li>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20260108101034.280787-1-christian@klarinett.li>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/qt6/qt6connectivity: new package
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

On Thu, Jan 08, 2026 at 11:10:33AM +0100, Christian Hitz via buildroot wrote:
> From: Christian Hitz <christian.hitz@bbv.ch>
> 
> Integration with neard is implemented with D-Bus therefore the dependency
> is runtime-only.
> 
> There are multiple back-ends for Bluetooth (BlueZ, Andriod, WinRT, Dummy).
> BlueZ must be available at compile time for BlueZ-back-end to be compiled.
> Otherwise, only the Dummy back-end is included.
> Communication with BlueZ is implemented on D-Bus communication.
> 
> Signed-off-by: Christian Hitz <christian.hitz@bbv.ch>
> Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
> 

Applied to master after refreshing for master, and adding a comment in
Config.in about the neard integration working through D-Bus.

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
