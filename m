Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C807C606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 21:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=afDO3RsJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 533AA60634;
	Sun, 27 Dec 2026 21:18:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O0N0xKWhs2X5; Sun, 27 Dec 2026 21:18:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1B7F3605F4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798406321;
	b=I5EYRzbxSsAXC0cj7tt3YMr+ePOAQOs8dQ5Zvm13ZutGl4kpeik1w4W4S1qa9e4EwFwJ
	 f0B5sq8xZha5Hn7Wdwfe+DBTMQX39ZsMtyR15tEaeoZU3Lx8da40yPZ8Psj+bI44yKs/m
	 IjHaMwiQj6CbLR7VcGiM0TovHqaPXM+KjanhcfZIC0jczZfeMMrGG9TQkNkfdwLi683iX
	 vkEpDivPRDRw61aAnK5cvgPMFN5i6tb8oQRkLVUcjGIsEH382b/z933nYJLdHQ+uqQQuG
	 I9LRMvx3MTKHG3fldfXTvheQ5OMeEeFql+DL7Ls+F2VWNNjX2e5FSvzdw5wZsnYhEZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798406321;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=jlY1eZ+mW6qGUanmdkG3ERzhcp3YayATXAJdjHBbfBk=;
	b=RMq0ZMOyY9IFtrvqkOoALgMGFIHs+bY7ocPJH+qlPJPDsjxp19YVblIeXyR+x1N+mFEx
	 eOl5zN0kxiPZQnpyXpf2i30RBcnD0bmJK+hqoCj5+dqoDu1rTy9o4IQ3zwvtxNplr6zc8
	 j6syN9W1JQfDg/8/cylzIRz8NOUJZ+JN/SLwYMx56NHAkOLuSlyUmvU0XCJ52ww5fw/vC
	 QqjgvWNVQw5LdSXTAMWdPxyZHzG/uphen2L/pX2iT2hj98kmgkVf++ZpBTU4sLbHrXbBz
	 HKynQ1uIjPyFNBqUwoWMdMDtO4byzOiYEAG2oC91CEV3McnZfSmRHH8RE8Y3bRxa78Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798406321;
	bh=jlY1eZ+mW6qGUanmdkG3ERzhcp3YayATXAJdjHBbfBk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=afDO3RsJllX0mhG9xiFDccGBObXC604rTWCrcUx/4YUFtp+CPLeOjLyyHeBf3ISX0
	 iEp8LWT+ORXlzI/Mc7NXdbUE/2TmKiavBjjqoSa/iDq5b9++oISaExBbeOGSnqyLp6
	 u+NQyuPNjI5piijE8qH7F3UhiV9bEPp5P24JcZ6HAAR0AUQpDtTKBC2k5qZMnJnH88
	 yANC0qFWazRHkP/InYv5+Sxcsr0dgiDTKpy9t/gq5x4y4D1eHjYg6EsTMKXU5JFg6/
	 wcvdNpqpWaHQL0nb2VLN1MCxeA8HFOqfcAYMxGexF4F2FZUcqzQZK2eXnfGPmYwiPG
	 LJvEEEFZ8C8/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B7F3605F4;
	Sun, 27 Dec 2026 21:18:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0235BD3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:18:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F41F4605F4
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:18:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n_1CM58cDSKT for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 21:18:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 09BDB605D4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 09BDB605D4
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:18:35 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 7AE30C12D4B;
 Sun, 27 Dec 2026 21:18:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 841C6604C9;
 Sun, 27 Dec 2026 21:18:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BD2DB11550051; Sun, 27 Dec 2026 22:18:32 +0100 (CET)
Date: Sun, 27 Dec 2026 22:18:31 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azGApOB1C-c_GwmS@windsurf>
References: <5ad95a75ead3b2637aeaf4241bf4a42bb9a2864c.1798207954.git.giulio.benetti@benettiengineering.com>
 <33be9c4adcaebdecdb0fef3113f0a1a40a573108.1798207954.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <33be9c4adcaebdecdb0fef3113f0a1a40a573108.1798207954.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 3/3] package/Makefile.in: let msgfmt find
 ITS rules with per-package directories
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

On Fri, Dec 25, 2026 at 03:13:02PM +0100, Giulio Benetti wrote:
> udisks fails to build with BR2_PER_PACKAGE_DIRECTORIES=y:
> 
> msgfmt: cannot locate ITS rules for org.freedesktop.UDisks2.policy.in
> 
> polkit installs the rules in $(HOST_DIR)/share/gettext/its, but msgfmt
> looks for them in the HOST_DIR it was configured with. With per-package
> directories, that is the one of host-gettext-gnu, where polkit.its is
> never installed. gvfs and any other package translating polkit policy
> files have the same problem.
> 
> Export GETTEXTDATADIRS, the list of additional directories searched by
> the gettext tools, so that the HOST_DIR of the current package is used,
> as already done with PERL5LIB for host-intltool.
> 
> Fixes:
> https://autobuild.buildroot.org/results/ce3524868e6a225b7b52e33bdc368773036d8d5e
> 
> Fixes: c20d31baf471 ("package/polkit: fix install of polkit.its")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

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
