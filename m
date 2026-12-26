Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962AD606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GU/Js0Kd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6E05F605E9;
	Sat, 26 Dec 2026 22:45:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ohAb8k1cYXdk; Sat, 26 Dec 2026 22:45:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8F2E5605F9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798325101;
	b=cqiRkDagewG8dRwi1qfSSio0kPndPBDG9hafAj4kkIr6ET8UJ5beJjTlCWrKyM/3rgQ0
	 3TNGQETiIU9QDeYKTCp7QX9pZsBlkC+ygn0XYtVIP0MGVGRQn8NVcuGOBnyrXwJ+vVQrM
	 5Hlw28hffWHzdBytCGuC5ea/NWkxtbaZh03ZKFBxATQKrnclPaB8JNO5AxB5wQW9VRpd7
	 JjZ4tjPMaIImQsXTqRojEGfqdS738bUqBuwPDrPN0zgeZX2Qw1euas3omNzrEQUZX7Yil
	 J7GVMfp1nvbbM8q9s0BQug4u/KjVTtI5HLd2fYA3okIJJp4QBu7xAO163+Qn9k9Z4aQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798325101;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=l7EJiJzaP89tMS6zNVG79lc/8qfrbu1uTTXihUy/ATE=;
	b=oX5mcgnut6+QzhDnnoGHnxEmCXayJQRfUX0nM5qd6fC2eonPs+YBVKoSQ/SwIyXlrtZn
	 GEq0FiYP77z48ygUS/vVmVW3nAe8Bv+2tfAFLHsAUBvvJqatmcP3utJE82Dlh8+D3fhGM
	 o1jAwldfSgsBWVOoOrt1P+OYIaFlHEu5DSgoKDTNOi1ge2xeJCEOviuFqJMMC1kZ6rdWZ
	 BhbPyh8C6bdhD4ltTXH4AWJmz6Woi7ZsV1TQz133vSXb3CKYFfMcJBvpTyag8JypesfAy
	 vwBPsHUvqn6hcRS3lJfpXIwf/9TY5XPthYiUuEZlZX9FdERgrGQrp3iGobwe5GxyIag==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798325101;
	bh=l7EJiJzaP89tMS6zNVG79lc/8qfrbu1uTTXihUy/ATE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=GU/Js0KdurB8ys9AU5DudRimnZuxeTdt73nobX3HsgkeHJeXIbiDWTQT6FsOk0/TI
	 Lv9n6KafzNrKlK/iuBQQcyzUodpPIGarSWudhMaKtcmMhzOflVNpXOoGXT5U0bN0HI
	 r1YDQglE2qjjNwqhA9uPZJsF5j2PsF3qjNcqJ/rslRE3qVCn8sBJ2fluCsyXrPfkm4
	 dAb1le8xZ0VbSy1+T4G96lXTQzqhZBtm2QF22v6LRTjtIdlJ1nj9su+qoDUYx2KTu8
	 XiQNJppIzbahciFxmXA28+eDtb8TmwihTuWMvgheASjIXWCL2A45hKUIpxzQLl9XsR
	 R8boxQKFw0l9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8F2E5605F9;
	Sat, 26 Dec 2026 22:45:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EB7532A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:45:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D2051404C1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:45:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FBCvJ4lzFBvo for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:45:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C4E0E40411
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C4E0E40411
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:44:59 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 9314F1A1C4F;
 Sat, 26 Dec 2026 22:44:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5351C608A6;
 Sat, 26 Dec 2026 22:44:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6DCAC11550051; Sat, 26 Dec 2026 23:44:52 +0100 (CET)
Date: Sat, 26 Dec 2026 23:44:51 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 buildroot@buildroot.org, Sergey Matyukevich <geomatsi@gmail.com>, 
 Lubomir Rintel <lkundrak@v3.sk>, Julien Olivain <ju.o@free.fr>, 
 Kanak Shilledar <kanakshilledar@gmail.com>, Jan Kraval <jan.kraval@gmail.com>, 
 Kanak Shilledar <kanak.shilledar@axis.com>, Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>, 
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>
Message-ID: <azBDS2CLAa_RhJaU@windsurf>
References: <20261226182332.679010-16-angelo.compagnucci@gmail.com>
 <20261226215147.1025381-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226215147.1025381-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 16/19] configs/sipeed_licheepi_4a: bump
 Linux to 7.3.11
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

On Sat, Dec 26, 2026 at 10:51:47PM +0100, Giulio Benetti wrote:
> Hi Angelo,
> 
> > Linux 7.3 is an LTS version, and its device tree has the Wi-Fi of the
> > board.
> 
> 7.3 is not an LTS: kernel.org lists it as stable, and the latest
> longterm is 6.18.

Incorrect, 7.3 is an LTS release. See https://www.kernel.org/releases.html.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
