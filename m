Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4781A606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=H/wrI18b
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 23EB480AE7;
	Mon, 28 Dec 2026 09:35:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 202YUJys8p4W; Mon, 28 Dec 2026 09:35:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 59CC380B04
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450552;
	b=UIEt1CPh+2ljZR9FwQ5/VZhk/WrriMVznC3XSULQd+GAd3hbhseAfg17al0LzcbD/DV2
	 e9Rmco81oOJaIOqVNiJrXN39D1+SNNZUW5fAz8guJ2n6sHQEvwsM/TAf7gk3Aj+9lWoLr
	 1e9X+2LM5N/FfEe7x4BiSsSO1iAPhMXJ8xKflQOF/rJzWGTQ6S1bmp4vwGA1q3PEko7YH
	 /xi5wt1GYT1a0ROgtWJenZsFCwXigkOKg7L30Ilp5BYSMtJK5UbVT2GLmw4HAdfWP6aiO
	 aKhIjpT7o+BwMY/65xM6y115pNGvvPic8Y/m3K+Z9EeYm5woNsLPUglS+jIsiZWRApw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450552;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=HB3K+WqO22gwl31QDZjZAOFXmlT9r9g/KZLYVil1ll0=;
	b=tInDL5hPJerHPS4HLOPUmw4d0jylZeUG5HhrWovm4nem4vWrJHIR1w9j7+4XP+IrE3qO
	 8kJ54zFlcPyv9/SYNMrLciEM0tNYNs5jLuKMjrTmZ0mkmCK89koK9mKial4lX4zeo4hC4
	 cNoqFPDxDWU2m63YcBwkKWqD7OpUzK/QtqrqTYosi07EjwzU9+xdFr7u67U1ibEJY+iwf
	 gDbFOEHTtU+bPCT0UPDz4s6fqdlquaBNkfeaagbRRFLisoOCsneffqg0kFoJ76YYuzIVR
	 HD0i35xgHBpXp5mU5Fzk/UEx5kJV/wVKTwt5lnI4FpP49gNrkUAsb6kCjfi+AhcVTmw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798450552;
	bh=HB3K+WqO22gwl31QDZjZAOFXmlT9r9g/KZLYVil1ll0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=H/wrI18b+zEUYiDoT8D56Tuu4YApZOvQnMBS4/V7j5ANWnPYGU4xmq2CAIaSEXn/q
	 CKjypazisj1NjgOEr3Joxq1Pf+UHtFe4iRR0fG9B5xCkwCZpwU8tUfJFoaqcfA5aKJ
	 EttR3tThkqAi6uMOskVQIgjD7vAD2J1wr5y+/MxfT/SbCZrNdFoQ/gGgVxUrtyMECW
	 0nXIC2X+Qw7fodSSDH6iiliRCwge02/WZapVylnekhMZSaupjRcWHNRq3iwQpztO+8
	 tHVpHsLkB7agk+sEaEUvzKwqwFWMAitn624dma9S6Y5EnI1WMO4j7pjdZYhBifLC5M
	 AoryGbLZq0hOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 59CC380B04;
	Mon, 28 Dec 2026 09:35:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2016E49E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:35:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 069E180AE7
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:35:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bY5seynl7x2d for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:35:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2C25880AD6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2C25880AD6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:35:49 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 8E2961A1C77;
 Mon, 28 Dec 2026 09:35:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6303260776;
 Mon, 28 Dec 2026 09:35:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 76D0411550051; Mon, 28 Dec 2026 10:35:47 +0100 (CET)
Date: Mon, 28 Dec 2026 10:35:45 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <azItbX45LwoP2Rc1@windsurf>
References: <20261227130325.1104297-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261227130325.1104297-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/valgrind: replace the mips64 n32
 patch with the upstream one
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

On Sun, Dec 27, 2026 at 02:03:25PM +0100, Yegor Yefremov via buildroot wrote:
> Replace our patch with a backport of the fix that was merged upstream, so
> that it's clear it can be dropped on the next bump.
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
