Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C49B606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ReLp+qSo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5443080C70;
	Fri, 25 Dec 2026 22:12:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QAgGo0fbjj30; Fri, 25 Dec 2026 22:12:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A380180C77
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798236757;
	b=NuXAnjC4JLEqZZwTiZ0guJFBYveuTtUFc/A8pY79c2KeNN69gwMqFB9t7g2ii718K5MW
	 c38FB1a275NKMzu5B7WmqBItBBRgRG3ESGtYi9PziHHmptgAEihSrSJIFHOEGFF1zPOlp
	 Lwyl9R2XKlDdxKsYRIM/1hvs+G7ddHiVz/20obHB1z0hY2AE1sDDeFEszuqEcUUUycDC+
	 YZ/+q3wJOyesdEq0cEWphtWtTE9qSEKsuyhvHY1Pl1xq3Pag+fhrCMj2OcJksXpd3luq4
	 Ftogg5BRhgMZ1WlJbkf9vtNzhhaeivM1gnnJSnUbsjY5sOA1mX9XCHeLBiAHSQnan+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798236757;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=u0rPy0eKPOt/GbeIp9RZ+QS+hdc44XMYQkz1ki+ZqKo=;
	b=MNmro5gRe4Q7PUDKxsz/lkLk833pmQpj231aw6CCTI5U+DtoXvk5k5SOXaUkEX+fJMoj
	 3eiN8dvi9yc1J1OXG+SMgdTYAFL3IhNX4jbtVJo2iP1DbKezVu9jJdz6pcEVf5IIKpNqI
	 gyk4pVtgLaa+AWDx4llUWOarS+NL6mKXYX93fnRzI2IEwM7mujl9Fl417iH0NgAt49tN6
	 FLn86XZjv87U4uB9bQxRTEHONrxgQ3maMt+3NYRKbXJ7xPPpm3H/ovcCr7bjQ8IONNRRP
	 m+fp3/BzSh5PtFvYI9s92KwuNVY3iQc7TvqLyiBdSVY7uHMPMOtiZhuuWGXwugVZTYQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798236757;
	bh=u0rPy0eKPOt/GbeIp9RZ+QS+hdc44XMYQkz1ki+ZqKo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ReLp+qSofS95YKIZwsm3YwvcqVr0nm9C+beG6JbNOOPnGPZ3znud+bWfN2NXrBuDq
	 aOE7BukikXQbOmQnxls4Rd9ul5mPJ/VfDrYc6RksgWSbGbU/YtN+Cmot/9fD4Dcyct
	 P7DQ7Oovc1FgbbN0PBGgtDMjSmdJ8VEucgfdA6W1PJ24uBqDwfNOxUw5Q2+RbLP/eE
	 CBEwkKwc0g2Byxw3bhIh1Em6EK6lmXOcVYKLvpoK5Kmokp7e3Z4sVg8VQmBRdOrWrL
	 0I9h81PSqIvBWs2ctYRNldmPNF0hgkR+qZQfIV+8/kn877mAuVwjqSLNOoG9a+pUrB
	 WWHUbOuS/y3MA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A380180C77;
	Fri, 25 Dec 2026 22:12:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 067586C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:12:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0434280C77
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:12:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x2MRhcrzEuKk for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:12:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1E5F580C70
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1E5F580C70
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:12:35 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 1C2B04E41764;
 Fri, 25 Dec 2026 22:12:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DF34C602EC;
 Fri, 25 Dec 2026 22:12:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4AC7411550051; Fri, 25 Dec 2026 23:12:32 +0100 (CET)
Date: Fri, 25 Dec 2026 23:12:31 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Edgar Bonet <bonet@grenoble.cnrs.fr>, 
 Ludovic Desroches <ludovic.desroches@microchip.com>,
 Simon Dawson <spdawson@gmail.com>
Message-ID: <ay7qTFH0W_CizyrB@windsurf>
References: <20261111154553.673632-1-angelo.compagnucci@gmail.com>
 <20261111183756.2235235-1-angelo.compagnucci@gmail.com>
 <20261111183756.2235235-7-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261111183756.2235235-7-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 7/7] DEVELOPERS: remove Biagio Montaruli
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

On Wed, Nov 11, 2026 at 07:37:56PM +0100, Angelo Compagnucci wrote:
> After being reached out, Biagio asked to be removed.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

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
