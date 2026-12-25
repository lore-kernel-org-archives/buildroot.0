Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F015606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=crAWVPzH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D6B97406D6;
	Fri, 25 Dec 2026 15:50:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YGctcJn_4tV3; Fri, 25 Dec 2026 15:50:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 02D8540639
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798213832;
	b=qVeuSFNH8JJSjt86E+t1dw9yZ0UL1SJSxnJ/cz48tbUtkdeMTjwp/8NlACobm2wBvVdm
	 ULNshgp9BH9K30TiDUVljubk9gMYEHXDDzUL0tLHzx0oi/WmSfaxkHVCcsHzUolIX2w0w
	 cESzeujLw/AYyKZ+LiowDjAMwbIM456zOeLH9+PBDPIVeCcBgvz1nhsYf5/s7rJRbGAlJ
	 6nu7JzDxZr/e2STQr5d8/GAdGgekMp5P1FI4eYawv42giK6af2zz79DFBoaYjmwa8qUpK
	 NnMc+aWZyR2U2t/m8qd5bH3YoWsBDYtIGwhYci42lD29FaHFBqwzkW5+5xgp5iOgChg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798213832;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=6Dt5ZsHFVtWrxkxcSrm4tmLNis6WZ+hzGqNHHNuT2ZE=;
	b=ULnifAPlihShbPn8G+0GkP931TpLF8TTTSg0nBDMrjKRLQLK2mwZ6aydrAKtLOJSnNrq
	 aI/Xc8MUTrv7pdGh2WItmhmzWKyDUH8rVZPsUcDXUpvRxaBA3puXLO7PGEiw7UsaIXWml
	 u4gSW4ia9nbamzywZgDUsWz9P09rWiMSHYWInX8D0iB+eg+UdkqpLM/uU3eWbERvjXHmB
	 NoPTDk4xB2Z7xeiqt54QwUTmFTExd1RCnDfex86qXBkaIwjLlry5Dly2N4IDTyEKyuYCa
	 E3EMKoM6Oi/MEsb0nlu4b5st0zQoST7EpLMKioNFrQEBnzoFZIfU14Kh2av08WiNu2w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798213832;
	bh=6Dt5ZsHFVtWrxkxcSrm4tmLNis6WZ+hzGqNHHNuT2ZE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=crAWVPzHsR6U/OQIejmdvMJMpkupRJi5J1CtGOCA//Vy9IXonvhg2eUEYzPOgQMGL
	 zkKW2cPiS3bCAyKCFTPTTzPuTnoDHTaAs5GNuv7xVatBRGh/3uIAE42REjZ9JuKoG7
	 I6OPWDmdJsYcukZ5UdT/wsAbipI12UCFzvjKWEmS9aKj8JS8PKnOEstwdN4ABCoAHE
	 3Y92p3WzJ0k62a2iS7RIiDchumsAwTtdkjmrcLjSnVOztTv3A0DLx3VxBtFO08eq70
	 TONZNZ/fhkuV1yKdkg0lzcDvMW7p1S0eJtaR4c/6p7HrReRIG2YCfAxQ42FiJTrErP
	 KsH9jpVtkMJjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 02D8540639;
	Fri, 25 Dec 2026 15:50:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EA44A22B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:50:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E7805400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:50:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BK2nH1sEdCk9 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:50:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7CFAB40068
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7CFAB40068
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:50:27 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 1E6831A1C0D;
 Fri, 25 Dec 2026 15:50:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D051C602EC;
 Fri, 25 Dec 2026 15:50:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9970411550051; Fri, 25 Dec 2026 16:50:23 +0100 (CET)
Date: Fri, 25 Dec 2026 16:50:23 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Fiona Klute <fiona.klute@gmx.de>
Message-ID: <ay6Ql1hEgEFtUN8Q@windsurf>
References: <20261215102454.119390-1-angelo.compagnucci@gmail.com>
 <20261215162828.2411511-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215162828.2411511-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3] package/optee-client: fix the
 S30tee-supplicant stop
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

On Tue, Dec 15, 2026 at 05:28:28PM +0100, Angelo Compagnucci wrote:
> tee-supplicant is started with -d, so it forks by itself and nobody
> writes the PID file. Stop always fails:
> 
>   Stopping tee-supplicant: FAIL
> 
> Run it in the foreground and let start-stop-daemon create the PID
> file. On stop, wait for the daemon to exit before removing the PID
> file, like S01syslogd, so that restart does not start a new instance
> while the old one is still running.
> 
> -d also made start wait until the TEE device was open. This is not
> needed: the kernel holds the requests of user space clients until
> tee-supplicant runs.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Applied to master, thanks! One further step would be to use the long
form of the options, and generally align the script with the canonical
example at
https://buildroot.org/downloads/manual/manual.html#adding-packages-start-script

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
