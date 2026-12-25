Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91C4606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bPnncaTS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 89A2580760;
	Fri, 25 Dec 2026 15:26:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tf743__zC4U1; Fri, 25 Dec 2026 15:26:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C295B80663
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798212396;
	b=nLIpV5zbqslA9F4mWUJWNGgV/HOXilGEKuSq4dVoaipeJ/gmNg3Lq//y/UdUe3w9Qecn
	 BtlgwFYkGilW+7X6Wf3w22BAGFjclKwlRjw+bMOwyMf5BhCs2AHwq7GNptg9yw2qXvwq2
	 EwI0C7UMV/AyH0n5wHvVWc5I14cw99q4SV4N4bn86EMPDfQ7HOs3jalwwRNQl1Lf9oL3X
	 4X7ejFU79vvZGFbYB8xExAxTem8iXwY1qcz+LH2mZeRq2bd/mXrDQblWwJf/IHVbnQTfT
	 U823NCq5i9G/BJcEr66JR4LkrSCY6XQWBJTzPYbQixrVbxKJLaCm8wlWO6GbrYU1L5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798212396;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Lg8QpCCIvWO10HZu513yHFuAM3k5f+I+9a5vbhholzc=;
	b=bHbXggy/11YDei7gCf+4vChwHztJ4UMOYXN+SDP04akLcYnIbAFdlmlfgp60jvW3QeUA
	 axxtUEJcTLnTu1+7l54gZAhtf0YCqqVpEkAPNZqTg5miGLccb3JTaXQStjjbZGqfIuFhz
	 92hHgr96Dv5RTJ5HGiaa990IJW2Nq/Lt87Q32KbJZV+SLRZ5R8wExgmNJzNfHm4CWw2JR
	 fbRQ4qMcgfrqD0B4vIGHbsmk2hojoZUe6WR951XkD771nuNVehLUFRAVdazToysFFgCPH
	 6kV5yjNKyOGpS6VgdzTy6NjTe6MzOwZLZ+oSjXUWAm2XHXhPLCKXhpVzyLcEmhThADA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798212396;
	bh=Lg8QpCCIvWO10HZu513yHFuAM3k5f+I+9a5vbhholzc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=bPnncaTSph+9cxW9x+vpdCPgnoHaLIPAnMUgGcvRWR88610idcx0sp9asPml6y1Hv
	 gBgMbk2qAqq63gywE4dFO3dfDiNh2FglP5lcf3W87EqkuxceY02CeTC5kDfvyGqydL
	 ohkNPqi9nqvYfcALFgIJyRH3BsbhQ7clziqVjgsMy+2tkFK++jR2bAXnQKymwJaVJ+
	 WMJ3b+3qAp/wV/cnRHTYiI+/UqcBU8s7oJZNR7q+9nP/ZTWOMsfA9BZnNAmxvcs1ZM
	 Oy11KZyl1DZJaFsBcfjAu+q/sX8HkArC3U3+BvwVYjeVvBUQZD+UByEWUl4Ofmxh/Z
	 6MS8Let+NXi+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C295B80663;
	Fri, 25 Dec 2026 15:26:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5BAC66C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:26:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4D590400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:26:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w4ZdZTDAShr6 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:26:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 6B99F40068
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6B99F40068
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:26:34 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id A63834E41ABB;
 Fri, 25 Dec 2026 15:26:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7577E602EC;
 Fri, 25 Dec 2026 15:26:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7B7AC11550051; Fri, 25 Dec 2026 16:26:31 +0100 (CET)
Date: Fri, 25 Dec 2026 16:26:30 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Romain Naour <romain.naour@gmail.com>
Message-ID: <ay6LAvl-gaHQW1-2@windsurf>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
 <20261225102048.829656-10-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225102048.829656-10-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 10/10] package/bullet: disable demos when
 extras are disabled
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

On Fri, Dec 25, 2026 at 11:20:44AM +0100, Giulio Benetti wrote:
> The RobotSimulator demos link against BulletRobotics and other libraries
> from Extras. Without NPTL we disable Extras but still build these demos,
> so the link fails. Some examples also use pthread barriers directly.
> 
> Disable the demos together with Extras. Keep them enabled with Extras as
> BulletRoboticsGUI needs BulletExampleBrowserLib.
> 
> Fixes:
> https://autobuild.buildroot.org/results/524102dba5f52e6b225b119be3389bd419c57510
> 
> Fixes: 5f154799b6ed ("package/bullet: fix build")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

I've applied to master, but honestly this feels meh. If demos need
extra and extra needs demos, then perhaps we should make an upstream
bug report so that they fix their build options?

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
