Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AD3606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 09:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=q0/Tkbb9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C57DB80859;
	Wed, 30 Dec 2026 09:52:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HUkj9Bcrthgc; Wed, 30 Dec 2026 09:52:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E7E5F80664
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798624337;
	b=FjjXhOyjZw71fsUHMW99Q0OpJWNmaVqFYPO5Hl2fUZ1v/coDbKoT1TjXZJhi3CMporgv
	 0hD9JJo/DTH26orjNvYZ/7p962wd5aJ4snk+otmPu3Z3f9JilZB3GHmBPVaRNcdsHWtsI
	 kdn/8G474N3O4ngZ0LXQVV014zYdl/q3rDviIApyUhqaXO3YLM1XPQFgfSrLip7b9nMpu
	 CjEC5H2WBiNP3OgyOIOUpu2ZId+2Kt2t/IkPTc0KjTRblQU41BjnH/aSGMKC0ciSBM000
	 HWb/tSZd5E2RWVqyjduq3skyXpKNG+wYLIldC0joH/xtUmYSqMGQ6O1JJgyy23/beFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798624337;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=BgI7S9+7WR+yCuoxCK51bu5a8wJs2Z/rKGM+Kc8YD04=;
	b=UyBVkGi15VKhixcaUH4rIZ6PhGYYaXeRAHgQRGE/TxNH0rKuhCQ5AW0aR/hakhl7LTSv
	 76xXOS3d47uELx5ECMKzd2HxHr3lFoKox+OWa3YbLQmhQ4KvKFolgRoYGl9h5uPKYmCFA
	 RAE9E0jfhCJe4vQQE0Uz1l/nAR/40WAoKP0pXBcrbqjosHTYs4vUOxo9NT3QD+Kzz6Mfz
	 QOhRrIgqmnGqrUKvdO/m4NvoHpyv9akts1RKQxqhhFyO5JWFIebrEJz2JI4znBs6lJAvm
	 m8uYmcHg87pWWtXfpyUmltIRI5KtQZ98AqxWNFPBN73uoala+bJWf8LcFmJyfFZyoXQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798624337;
	bh=BgI7S9+7WR+yCuoxCK51bu5a8wJs2Z/rKGM+Kc8YD04=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=q0/Tkbb9BRi+WsRGf1bIRJM86zI+syCvbRewL59i+SQyzkrUOiu9l95VQEfUBQpKF
	 61JFTaFPC8jMiqP20xrJ60tBMEhOkB1VENP5vlIPOpf7iawjLnNTcau9GDtssYgtKC
	 FxabvnyiuiC5Q1oxb+HYg7pi5H/e5lSLpFvwsWR1UEwYsSr1/pc7dX/Q0JVyrHAk6M
	 Fp50UhYCc+Aj6DMPIRp/lbOw2GiAW5+MCMSp2WoUXN41DYKVuzXn6I7GOXGUY6mqDi
	 PRPrbxNLOLc6ySOOZBmBLPRWMw1myiuT/63GUejgpuWY1mjtyX7PiLj7jYbz1vXJpe
	 AtSMLEXVF9s6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E7E5F80664;
	Wed, 30 Dec 2026 09:52:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 41036D7
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:52:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 327E640135
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:52:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ReH8njqGORu3 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 09:52:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A5C914009C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A5C914009C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:52:12 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 34852C21C1D;
 Wed, 30 Dec 2026 09:52:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D45C4604C9;
 Wed, 30 Dec 2026 09:52:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E556111550051; Wed, 30 Dec 2026 10:52:09 +0100 (CET)
Date: Wed, 30 Dec 2026 10:52:09 +0100
To: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com
Message-ID: <azTUNAbEx3MGsEtT@windsurf>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
 <CAOf5uwmmOGSxr7cQ=+u24k3V0ZHTnQ4yX1gpJNFekUm5E5YDmA@mail.gmail.com>
 <azGRNDbIz9m5z7Yt@windsurf>
 <CAOf5uwmL9oKuHL5mVWvGmMU2wGjZQ35NB9JyEr5aBGXWVB11MQ@mail.gmail.com>
 <CAOf5uwnP_Q5QS1YRYhy9jMt5Zu2j8oOv+Nt=QfGNoqnsGgsqAQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOf5uwnP_Q5QS1YRYhy9jMt5Zu2j8oOv+Nt=QfGNoqnsGgsqAQ@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 00/22] sstate-cache: add shared state cache
 support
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
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 10:14:20AM +0100, Michael Nazzareno Trimarchi wrote:

> I will send V3 that:
> - drop overlayfs support (it's not a buildroot needs)
> - remove esoteric script that and move in Makefile itself
> - add a layer to calculate timeings and easy tests

Sounds good to me!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
