Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4497606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sASH+ddF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7DA8380D86;
	Fri, 25 Dec 2026 22:13:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EfjBKQNnatfu; Fri, 25 Dec 2026 22:13:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B840380D3F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798236823;
	b=Oi52duHW5MmkaXw73p3Q96TDIglmhuGj0xF0sxoffJjPOftltA42lAPrqxHgkpbTGe/r
	 IpFAeMfI2dfmR8mUK9mZYthbGW1sTxCPiF9AWToBJuqLMeVKFwcumVAnAQTdjxmD8Bn48
	 /Np1cQzw//WtZYLGrNcmgvb9TnfFggBRJPYBpfCv9NxpJJ5JBpGC2esreOava/euwQS0A
	 eV9CxwG3FW5RLG+ikrQE5bZaeDFLVb+NLsWxncSoYPTVCh5JYwVZHX2tR8H1CVhGE8f1j
	 14MtH7y1kDqIMX48NZpCJJQEG/77BeIBgRLuaffqqzRCPMlFedWi7zWTRF46aTC/Bzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798236823;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=xaTNIm2+U9K6/ij7gObDUJxMMsFvB/hSWYi/spw5HH8=;
	b=Wsi5QZZ+eoQZtWCtahk0X83Ql0NOZ1YX6/cG41b8syfl99tgU8z/FLzv5LgIpVaO8QM7
	 AGvQiF/aqTVjZ9OPx6RtD1pogvSq3gQFldXPi703e6UQkoBhu2X7tZ1okxOF4zlS6xcDq
	 MkX0ZA0qfeP3Y/fh3pgJzXpBi8UhfMcQOIpihOpkRRUrKRX+/KsUBU/JvhX3UYECaaRYP
	 Nf9+SMK+8Am8Lw76pIsv4Na3h9pKl0hr4Q/MpqvK0xjK9ZksaCUQSC2uxMrD6nnbanaR7
	 pnmDt36glrt8yrOKtHA/D44tNQL+gtfRhiSCGPFBSsGaHzrSl+sr2fmCA0/+wJVm9xg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798236823;
	bh=xaTNIm2+U9K6/ij7gObDUJxMMsFvB/hSWYi/spw5HH8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=sASH+ddFfjY4miyoWJ/TGXDEdMC+IEs4CZ2r6oKwekBhFU3uciqpjipLZimzQ0FQL
	 kJPvs5ergDDfhdTpS7VhipZ+ReXzKtTdTVS+FJLcb8VxjqvdKvVlrwjoEcfP/H+Kup
	 KX37d7febUDqLZcKM5d4o4gAcpQWHNF3B/iPJxlM8jH+IwxnFewPSwo0q1LJkrswzB
	 RDxnBLai48ERwaNBSFjc62/Qrsv/dHHRaXed7/5HPGEVYaIAxzzeKd/UcCXwz9FOGD
	 TdFkPZEkPqSD1bdS5jtafP+bSCRFj9j1MJrKC6UrqeM9GWmJ07plxX5wceQL9bvTJe
	 eZ63k8AiMN8Rw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B840380D3F;
	Fri, 25 Dec 2026 22:13:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 395E46C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:13:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2B8346062D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:13:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qobxG3D8Tilh for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:13:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B1D82605F3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B1D82605F3
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:13:41 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 82E804E41AC2;
 Fri, 25 Dec 2026 22:13:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 525A2602EC;
 Fri, 25 Dec 2026 22:13:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B457311550051; Fri, 25 Dec 2026 23:13:37 +0100 (CET)
Date: Fri, 25 Dec 2026 23:13:37 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Edgar Bonet <bonet@grenoble.cnrs.fr>, 
 Ludovic Desroches <ludovic.desroches@microchip.com>,
 Simon Dawson <spdawson@gmail.com>
Message-ID: <ay7qjWOfjmd5qthX@windsurf>
References: <20261111154553.673632-1-angelo.compagnucci@gmail.com>
 <20261111183756.2235235-1-angelo.compagnucci@gmail.com>
 <20261111183756.2235235-5-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261111183756.2235235-5-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 5/7] boot/at91bootstrap3: find the
 memory@ node of Linux device trees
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

On Wed, Nov 11, 2026 at 07:37:54PM +0100, Angelo Compagnucci wrote:
> Before booting Linux, at91bootstrap 3.x sets the memory node of its
> device tree, which it looks for by the name "memory": the Linux device
> trees name it memory@<address> (e.g. memory@20000000 in
> at91-ariettag25.dts), and at91bootstrap stops before booting:
> 
>   DT: doesn't support add node (memory)
>   SD/MMC: Failed to load image
> 
> Backport the fix of the 4.x series.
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
