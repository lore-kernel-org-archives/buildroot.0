Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DB1606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 13:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rWbkWBuE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8AF30409E2;
	Fri, 25 Dec 2026 13:57:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XQsxahGBNHkG; Fri, 25 Dec 2026 13:57:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AF3234074A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798207031;
	b=tSLNRBp0Li6yJNY9VZk9IgaxWtftLC7fyBuJItoEj7zm/yItiidq4ctMUHz8MNYUEQaS
	 eppUCF19XRJBwPaNoSLJM20w0b2ZKd+iE+3awmW/eMq+IC5AbJ1fnmmWclPQiC0PPjWlW
	 f74Wlol8f82Ll2shxMjjzhfldDDoEhhjhlWUmlkhtposvoeQETae+zm+GcpJLt2E5Oqv5
	 ZboGF6a32wpyVd+Kp58T76tFQdVIPQ3Cwy6QLJEaqQ5HzeXl6ogzJhnr5pIZKR5ivW0M7
	 xZOaFfhMrrdJ1hJVIzvb9afQSKWUwg1kRTm9vYtqFbtdGNlxyK7EBUJ2JTACTTMw5/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207031;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=hi/ErFLyVdhHPs9S/nSktrrrZ930F4sg/RX1nzd4S2o=;
	b=dQs5V2sNumdoozUALBDH2d4GrUiVIXjl+4cl+QjuufQPtOqKxwI0t1MMejMuHMq+L2+r
	 OXPLqTUiwVfw2OpQEijR6Tdxr87F6E5mJfJEAw78DP3LPHDZZ6EbHMrwXFhMtIfXojNg9
	 fRZhTH6XPxQDnsmV/CpOMw6rI8gQckHCDwPSKEq9x+otKgecGAHo1pasYivPzIT1Stzgq
	 u7aHTMPvMljbdFyQ3UV0KB3R7OzD0xPB0AxmCgBH5vx8OZTjP0D7DFtjqaduj1x+CBivk
	 HAH2/mJKEX/vlQBmEKJgcLzDwdayWIYvRvxgvJ2BcxV8dBh7Y586PdRsC26+tRxp8hg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798207031;
	bh=hi/ErFLyVdhHPs9S/nSktrrrZ930F4sg/RX1nzd4S2o=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=rWbkWBuEPMZ2WRmxoGLripToDu2Q2u9uUTa0rfqhzbOoRwK15KBL76E1U8eMRV6MV
	 F+o+9hormJUc9j4VPsPopazMvcbefEXGtKqZbdfDb2aaMoJuOSIAbqwJK5GWTWyhd2
	 iqVL0W+yDzYB4A0jw2+DBuRJ/7mFwZUmRNxo0NnZNLz3nDakR8F3LDrVbRwSJVDnPy
	 lipPLPSTtG0FkqMdIJ8cEKwwZz0ftp+NAvR/YBEasR5Mj/m1QUbPbAlnZAaZojH7m+
	 uJAvzVqpYgdEUv9LelPB5IQBqD45V44w/59E2W4NTTw05oca2s9JADe/1s8XBcmsOF
	 lhdud4wy8wG/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AF3234074A;
	Fri, 25 Dec 2026 13:57:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DFFA266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:57:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E870C40707
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:57:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TWwAGYTPxEyg for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 13:57:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0E112406E1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0E112406E1
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:57:08 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id ACD564E41AB8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:57:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7C4C1602EC;
 Fri, 25 Dec 2026 13:57:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id AFE6811550051; Fri, 25 Dec 2026 14:57:05 +0100 (CET)
Date: Fri, 25 Dec 2026 14:57:05 +0100
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay52LBxq2yxXg6oC@windsurf>
References: <20261225002734.34944-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225002734.34944-1-pepe.schlehofer@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/msmtp: security bump to version
 1.8.34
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

On Fri, Dec 25, 2026 at 01:27:34AM +0100, Josef Schlehofer wrote:
> https://marlam.de/msmtp/news/msmtp-1-8-34/
> https://marlam.de/msmtp/news/msmtp-1-8-33/
> 
> Version 1.8.33 fixes these bugs in msmtpd. Any client can trigger them
> and they have no CVE numbers:
> 
> - Heap buffer overflow when the recipients of one mail need more than
>   4 KiB:
>   https://github.com/marlam/msmtp/commit/56a5aa37b233ee7a7099297b76f1e84d32cfac6c
> - Endless loop when the client disconnects in the middle of a mail:
>   https://github.com/marlam/msmtp/commit/fc89cffa1b179011a26d583734e8772f77998776
> - Out-of-bounds read when the client disconnects instead of sending a
>   command:
>   https://github.com/marlam/msmtp/commit/836240a3bf38a0bf6677baa2980ff131f5e7268b
> 
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>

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
