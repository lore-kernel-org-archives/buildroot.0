Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0757606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 10:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MTc2FSyL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 703BD404F4;
	Mon, 28 Dec 2026 10:43:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u_ErKB5_h8FZ; Mon, 28 Dec 2026 10:43:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9BCDB403F9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798454608;
	b=f3ZMxZr9u+9AQ/W8ABPejtGd98S2WtB6xK7zMNo5R3AzHKurDUQOXXPzypaOizsFnXxA
	 ClZPnlY85tVI3u9yXpqfWTwXMMk4MRJLSl44BUwsCjPKEn1bxZjXUtVN6+cQEJdFlP4dr
	 vLiuj72SNOmFzbEU58qrcIGMOY8N3qasbe+GySLmEro9nKAnkNeGTijDAULTG3rYHV7e9
	 GjVTAjCWiNHggWnXEXrrE2vjXeApof/hIQkcaTU52LS4N0egTMVHZZMrvkUI76X6QzC3k
	 tqWTVPH7bmJRFE8HPTQwm5uKCnnA4fEFQsp7aPbdvUkgSZc5SsGtrbLLTcnh3fzf/qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798454608;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=d1BrJ9GluQihG4Ob7HFd7QRBt/OJJCFCoBqzbOi3/DU=;
	b=In+Lva/PoUKh4qZnuHElbUgpM+mPI0gGb3hmUlDVax1X0di1XqtkI2egpnxKa5Ew/WYm
	 Kq/RA/yM5qZcFKU80ma+Q1cCJDqAUClnOgxLHcEJTS4uW95NZ9Q3gM4eQ5eX1+7QoluUq
	 6/EYwTutx1k4d84d9v03sQ7B/Cq0TbMGMvyrKHthL62lZxOOEuM4akndI/G29ZitJieVH
	 CCuRjUy5HUkxCpMPrq2SgEQccyU3CSN787ZsGyDLRyiED18LFG4vsPTkIQ12YP1U1JQJv
	 SR+HKOYjU/a/QFxtIU2qA2MrA7seUul+feRfrvTB6GcIFYtKP4Vj+FMGselTRBdKJyA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798454608;
	bh=d1BrJ9GluQihG4Ob7HFd7QRBt/OJJCFCoBqzbOi3/DU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MTc2FSyLLgfMOyFLQlN8BLPv/3brldgYjdBgQOVDDOBRkYkCY3yInKkOuNR5IUkPW
	 Gj8DvpUif0WePzx4VWUMn+O0pEP/VLCyO3Oo3Mi6To4W8r/z9EVPTERcIsbIHMQMv4
	 TA7w5QrMTQn3306IeVHnB8Oa5v1fVUqjg7ZF+JFCeZNmXHCoKVYGW5/trkw18Cmd9V
	 E+cDFTNwfnY4zDYKAjYGe1Fdk1TUa/WmtTVNu1aBs0RWa9LhAc/gLZz4ZF78KnmFyM
	 U8ruwplFnOJS5XQBnrG8CoBVH7NKeqnVwQY/9dBfTTTFkbbjTucCqRAmvENQJ4Vmv+
	 k2fMYM5LlF13g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9BCDB403F9;
	Mon, 28 Dec 2026 10:43:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AC9B11A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:43:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9DF79400D6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:43:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jyzwdGXRCEHe for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 10:43:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org BE52D4008D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BE52D4008D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:43:25 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 7592B4E41AFB;
 Mon, 28 Dec 2026 10:43:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 4ABD860776;
 Mon, 28 Dec 2026 10:43:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 12A2B11550051; Mon, 28 Dec 2026 11:43:21 +0100 (CET)
Date: Mon, 28 Dec 2026 11:43:20 +0100
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com
Message-ID: <azI9RQi-Oo07vz6g@windsurf>
References: <20261228103329.3469663-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228103329.3469663-1-dario.binacchi@amarulasolutions.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/armadillo: bump to version
 15.8.1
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

On Mon, Dec 28, 2026 at 11:33:29AM +0100, Dario Binacchi wrote:
> Release notes:
> https://arma.sourceforge.net/docs.html#changelog
> 
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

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
