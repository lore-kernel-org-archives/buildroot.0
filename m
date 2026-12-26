Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9978606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 13:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hugpfrQY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 83C0780C4E;
	Sat, 26 Dec 2026 13:02:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jWBz69xIinnF; Sat, 26 Dec 2026 13:02:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AE23380AE8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798290154;
	b=aXqcOA7qF3PvHRTSqzfNP14BnHXVjm15YtZTuKPgsX+bxRRfhIbwhKRIXWnBOs3zzgJG
	 mMZVi3vrt6E4GSWvUFCDdBtaJRwwxUGk79N6RtYejZ2539/c6hJqq3B3nbOJBW8DUwp4N
	 ASDDAg190f0e2+ePOAy/Fd+QQq/qeEzWk2Pc1TdFYbK207nFQP0UI+dSKF8D3tw180TSV
	 Oue2EesZYYizN/KWS/IXkv/5GNWpmUXk9prI6rimLh3iLE2dl6hf1EcoLk2N8+lWJlUKc
	 Y1WUC8zzrKjXAY+KuvBnMvapxJolirxKoXDJn/nnWQZ6r6U9Y0WpoPrDNO/iLpNYXIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798290154;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=70u/Gy4jCAGZZlI/HbG8DGQgr+pS+j+46CXTib6H5NU=;
	b=IQ8u6WQEZbICgyoJ8mxAUroLp6Y605tKk0JLoWANcRlNHoqzjeEfr77cnFc/s9/ZTlGp
	 8zzusQ4mk3OAwh37WVNV4/5GW3tQtUBzg8o6Z/bUxwHymDCTqACRog62VsdVqWzjmzVuv
	 yyuZ9+9ldeIFV5hO3Pkt9PfZEtZ+nW5pE5TD56I5+f0iaMukBBfu311ppLOTLSlfEqs7C
	 EmHnE23Y4U5HiAoGS49mT7K0Hl+ZyDLeuZJ/fK1Rlf/cAyhnbVVCRHFSgCQU4v3Y70Hge
	 E5y5PnCR3/fB4MFm3lbO9l8U2wBlo/Dqk67p2gTjyQn2YeREEkvjOB4ODsabQVKb3KA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798290154;
	bh=70u/Gy4jCAGZZlI/HbG8DGQgr+pS+j+46CXTib6H5NU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hugpfrQYlQ8EPzbkNU4vxa8sDsPDrhW6L2/lc7m0A0nywp8yoVftsc+QMgKg9rGaN
	 W6YAn/ZN+issH+z0ONQQ9ZsQak2z4Tq4W2YWCc330FrTQbsbuj7TI1PABcAOCn39rf
	 6yGwQYR0ExM5U4iQhW64jkdZSo1OUFby9mIDvtHam3oupRIwjweKCrD3Q6RJAB/E/M
	 faT4OqR6pKnK6aoCqd/tFviWlBYJ3/EavRfy/e8kn96ypzw/9At4XrBltsqxLY48AZ
	 clk+jWUP+YHb5OsjejWUZ88JYc6wQryGAHjvHzdOTizhWg2ux5xJIiZfRjGjRpvWUe
	 G54frJz7hrK5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE23380AE8;
	Sat, 26 Dec 2026 13:02:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8DF67D3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:02:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8011760606
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:02:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SSqXi0YRYNOi for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 13:02:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5663D605F4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5663D605F4
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:02:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 6363F1A1C3F;
 Sat, 26 Dec 2026 13:02:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 31592608A6;
 Sat, 26 Dec 2026 13:02:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E560211550051; Sat, 26 Dec 2026 14:02:26 +0100 (CET)
Date: Sat, 26 Dec 2026 14:02:25 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot <buildroot@buildroot.org>, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ay-6Yc2e2-MSeYx3@windsurf>
References: <20261207151938.3109010-1-angelo.compagnucci@gmail.com>
 <ay7jOvU9EBpvetTf@windsurf>
 <CA+TH9Vm3cfgnkszKfsLsdbe3SAxwbXyZ+vwen96WuFN6b8Jnag@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CA+TH9Vm3cfgnkszKfsLsdbe3SAxwbXyZ+vwen96WuFN6b8Jnag@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/esp-hosted: add a firmware build
 script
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

On Sat, Dec 26, 2026 at 10:36:47AM +0100, Angelo Compagnucci wrote:

> It really depends on how you engineered your board, but the most basic thing to
> do is let esp-hosted flash the driver by itself.

Hu? "let esp-hosted flash the driver by itself"? Are you talking about
the esp-hosted Linux kernel driver flashing the firmware to the ESP
chip? Not following you.

> This requires having the esp-hosted firmware already flashed on the esp module,
> and this can be done in several ways.
> The easiest is having a programming header on the board which you can use with
> a fixture.
> The other option is to have a UART connect to the chip serial port.

UART between the ESP chip and your main SoC, so that the Linux running
on your embedded hardware can flash/reflash the ESP firmware?

> It's not random stuff: is exactly the IDF tooling needed for building that
> version of the esp hosted firmware.
> I wouldn't think having that machinery in builroot actually is a good idea. Esp
> IDF is a complex machinery and you'll need it seldomly.
> 
> I'm using it exactly like that and I couldn't find any discomfort honestly.

Hm, OK. Let's see what Giulio thinks. On the other hand, it's just a
small side utility shell script, people not interested are not forced
to use it. Giulio?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
