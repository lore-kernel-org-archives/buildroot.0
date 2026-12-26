Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAAA606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 13:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Dnq14u8Q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4666D80CF2;
	Sat, 26 Dec 2026 13:59:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SaCrmINhfqDu; Sat, 26 Dec 2026 13:59:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7A77A80C8A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293595;
	b=TI6RheGEZed/9iz/qh1JHxtqKp2SOlKTn6tkh3J0dAA2vuvARTPXmxs9Zvv7aZyBSjr/
	 YparPq1wxb5s7Bl+VuYfkhBnvuXfetl/ZKhemLSB3St7uuUe/UaNwWxTqc8MnKmk2g3s/
	 NU5D3Uhiri5O3MRnEm83Uf99cFinfzzhR+kV6RHbWI54MzC5LfVWpLxgexVeIxG43H5rJ
	 PDJrxRe7Y5Z0F23EwoVKEoMO99QbRvDMwdKLGsPwCBe9/trMZhKyo4xpPmhB1beFz/pR6
	 nAH5HQ2bIKah+hR3wieYJUzcEu/wgW6018N6nwAthZ9DgeiiDskKJJDUfW5ye4yMKFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293595;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lJCz1DOrpxprW5nwsqjqO7Kjzj6DivKGs8jKlJjtXe8=;
	b=pjADg1CNvIpmnl0cWA/FEC+ySohQBdvvBJr8ENDydhZjhWuHfaSwVlhRzcyfvnO4qMgz
	 7KoUHSnUoG+Ja8rVpIPLaPEGsbu0UnoDjkzfYvOfx0heQQITzGReiaBN/Vwda+XiDzdZ7
	 K2try0G5Hn4L/iwlkyNooOYpuZBQWqI6jirCb7ms4i9RMJ1I9CtgN4iJE6/UY+rypXiE3
	 5zC89kNw2c5c89t5gkwTcjDBFwt4sWRQ++jGlgRitNeqAYbACV8wBt5+N1Dp6yVKyDYbw
	 ttwHS4XY//0f+ZpWl6vcdlvlrOI0S0X1A1VJQNNm11I2s1rQBYzC7T2QoKRGIHlRrwQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293595;
	bh=lJCz1DOrpxprW5nwsqjqO7Kjzj6DivKGs8jKlJjtXe8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Dnq14u8Qp1+h+2AO5QBaKdHduSU9aHgWdCFGu5CoiK16SemtXUNexGy0/9piVKhlH
	 utnqjO9vrU56z8//ACIRdWJlrml4mBjXHTCY1J4hn0w+eI0kz93J2G0KJh3WF0668g
	 ajoRZJ+QLFZ/x4AOZEu/5qOHNzz5PNvzjIzMxqjWl6hdNd6KSbq7wMuVU3Kc5+uVOq
	 yt7FfwrkqdR5yczqKAN/eJwoGdw6MJTcyTlOlwZQQW1sqVye6rGpBpcrs32BdO1cFx
	 NJiobBTgLXIH5/qSCoIfsfDO8RrLp98qJkWX8YpP5dgneYWHxaNLM/JdrAjlX7AwiX
	 H8RQefQz3RRGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A77A80C8A;
	Sat, 26 Dec 2026 13:59:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9578ED3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:59:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7B73980C8A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:59:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2NcARC9tItwH for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 13:59:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A5FCE80C70
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A5FCE80C70
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:59:52 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 3493BC0D63D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:59:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2F1A7608A6;
 Sat, 26 Dec 2026 13:59:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2E5401155006C; Sat, 26 Dec 2026 14:59:49 +0100 (CET)
Date: Sat, 26 Dec 2026 14:59:48 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Damien Le Moal <dlemoal@kernel.org>, 
 Kanak Shilledar <kanak.shilledar@axis.com>
Message-ID: <ay_IT7KiQhxGr55g@windsurf>
References: <20261102152258.1948796-1-angelo.compagnucci@gmail.com>
 <20261226113637.2904687-1-angelo.compagnucci@gmail.com>
 <20261226113637.2904687-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226113637.2904687-2-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 2/3] configs/sipeed_lichee_rv*: add
 hashes for Linux/opensbi/u-boot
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

On Sat, Dec 26, 2026 at 12:36:35PM +0100, Angelo Compagnucci wrote:
> And enable BR2_DOWNLOAD_FORCE_CHECK_HASHES.
> 
> The hashes are shared by both defconfigs, as the overlay.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> Reviewed-by: Kanak Shilledar <kanak.shilledar@axis.com>
> Tested-by: Kanak Shilledar <kanak.shilledar@axis.com>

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
