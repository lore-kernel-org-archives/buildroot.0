Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37918606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 08:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QKqMJipj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E5DC260720;
	Thu, 31 Dec 2026 08:43:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XIR9p3bmLusE; Thu, 31 Dec 2026 08:43:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9FC34605D3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798706631;
	b=OUuET84fkd+DlTYioNst4slWKBq0kR4cLSe0cLWNQZX4UsmVdXKtxepOfdh4Kkfri89U
	 X0baAKC8LHRPaBUjs3Au4TF6E3ofINk0Xscnf8GhP6KxQ+prF1HELHe/Z/qGellIre3gL
	 a3aqMLdhsQnKt+jo1VTKdPGVYwHmVHrnXEJanQAOabuHxNPXNjgdEwlUWIhtulWnImRl/
	 QkD1P3UeA87DkVXoM9ULoTx1fd+3vlZYfkrvoQ9TSp+gfoI2IgO4OyumsDSKS7chax+lY
	 yT4PN68/f0APWm+WIqLMThxAltXBwXTuAce+H0KGPotbUUrFSiHEns4wUyx6EJVz9gQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798706631;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Mime-Version:Date:Message-Id:Cc:To:X-Mailer:
	 References:In-Reply-To:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=r58xER9huUz68KzkXn9hweR2fWu5Vwjbn4y1CEtffEg=;
	b=eHLkihzyHpUpxKxtHHQP0h1Wpg7BM1qv2XP7Wmw4bEIJOjZlm3pcnJXUD1HRH9e4jRo1
	 VBW10IpjOjYmVsIx55mZ9YB/9LBdGWPAX0Z2jR+RwKBixIpWSSwQtUPo3nGeBzdP85ukT
	 FiV0TBEvUTpAEJe058w1z0TAbBtp9VQz/wo+AkY4NaMcAO4gs0YTMEIXwVbvth8lDscku
	 hP8FgrlixG2qumRle+kqrrVPTPy+G+QnyxwzXvJoirGjBdMwdw+DXDRwY9VM26Bk56J20
	 eeNOvn3NU6CTB3xv82HT4h5Bh2G5b+mRIn/hSFosdCIzlGETEQ3q0g/jdjSkuLTnXgQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798706631;
	bh=r58xER9huUz68KzkXn9hweR2fWu5Vwjbn4y1CEtffEg=;
	h=Date:Cc:To:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=QKqMJipjD4kzqeO/CakHZiK9+JK8SnJQRruhEIp40APng22ZRSHHBYJemjyvzgDW3
	 FruBqrSbDPRpmq88JkcRcFdmq2dVo5gz6FHZV06gY61X/NdORSIcOkoq6iu7OqREL+
	 +T2E0IMi1Q5ZXzMir51A1ugrGDqy99DEXCNmD/IJfKfv2hogpYz0N/G/1/M1o9u77w
	 yyVNWct/b3JADpk1X0nfS9VoUv8Y6GXm3GjMaHSBi6IAXVdAfSopwNbA6+iYFylAqV
	 KkgZD5mvkZZW+5B+3vpaXYtkQud4mHIdavoxGU7LHrLCyQqTtFU0ok9cOzBcoN4/Hn
	 yEnESaRFC9f2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9FC34605D3;
	Thu, 31 Dec 2026 08:43:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CE7782DC
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:43:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B482D40587
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:43:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UM-Ckv7LOPAv for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 08:43:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3288D40554
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=luca.ceresoli@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3288D40554
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:43:45 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 0BD911A020B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:43:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C601F5FB45;
 Thu, 31 Dec 2026 08:43:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 86E5C11550051; Thu, 31 Dec 2026 09:43:40 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Thu, 31 Dec 2026 09:43:38 +0100
Message-Id: <DNYSA5B1QNUQ.1BNSXWI0VQNUO@bootlin.com>
Cc: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
To: "Bernd Kuhls" <bernd@kuhls.net>, <buildroot@buildroot.org>
X-Mailer: aerc 0.22.0
References: <20261231082316.1176978-1-bernd@kuhls.net>
In-Reply-To: <20261231082316.1176978-1-bernd@kuhls.net>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/exim: security bump version to
 4.100.4
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Luca Ceresoli via buildroot <buildroot@buildroot.org>
Reply-To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 31, 2026 at 9:23 AM CET, Bernd Kuhls wrote:
> https://lists.exim.org/lurker/message/20261228.122452.cf8d0ea5.en.html
>
> Fixes GCVE-25-2026-12-93-1.
>
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
