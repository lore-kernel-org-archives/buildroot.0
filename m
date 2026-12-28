Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011C7606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 15:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DR303sBc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE100404C9;
	Mon, 28 Dec 2026 15:44:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jFxtAqcv9Gnh; Mon, 28 Dec 2026 15:44:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1F50040426
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798472677;
	b=IZYSomgLDQ4kvFjkBxtYPM1XyZJ/co7z1Al159xqRMbIqo8Xj848xYYXDG8rAr0T/tgK
	 MIutvqh7WwZU9eZu0PotPVMQ8Gb4XZ1+kIu3YaEMRdAK08+AoZ0Jixq3OGWqUolPv71PK
	 BzlNkMkLLhvfTr4MNMA8UMtxIiAv5LumhsY2GW5RqusGwtwszNg1DgZNhpB84GPo+Hmza
	 N/kateEIDkag3AeZKSNruOPM8tuDPfNRZm9W9bG5zb0MCjaEq/olsMzrnET+uitvJo901
	 +bxbGioWVcnlXkAxyS1D1GbUXIkCGNl+ngGB53Q9JFZOZ8o7WaHe8QgQRLuH6Dp4Tmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472677;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Jfq3W55t14SFp+bbBXzv/fAYPC+CCTbF/JuSiSlASVA=;
	b=YssDldsBDtZrw54n1T+sris+JGDeAkeg6361CkBdKSlUCZdY7fm1UPYicAKrkXRwz+aM
	 o3K/S3qq5RvMsmgpmTCItJsM/7bDy2P3iiwBN7GuZQiLTJlBI7V+vuC8eS7XA3UOdWCm/
	 mGc9FLGkzbMSmVStKxnZxOerjDafesDDrVaD2rYyYdfW9Ta4ljSSlLD2eb6r9N4pMDxR9
	 8+a6ak+0XA2HVkHOirYu6U3yZZh5ilGxfXX7vSbRTXflannIlkpRXe99VRC4pqNJTrt4J
	 tTtcuysv/mXjTL+GrT84eL1BzsEKEbNbfNvKcigA3XlktQ1rzGO+ekRfTxGnW6TQWYQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798472677;
	bh=Jfq3W55t14SFp+bbBXzv/fAYPC+CCTbF/JuSiSlASVA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DR303sBc4Qf8+It6txwr9gSpLlDJY1yNzBIz+V749Hql2L0Z+NxBOboUClUpr4lIu
	 qJW4TSF5Uk7KnAXg1knKzn3rXOre4TvoitaxglDm4fw32w/7dtYHbJBDNfnCoMXHy5
	 fPCQmeoh5LkcxS7zRNMZlWuhoRCX0xABwYk+IZtOlPUMhfLH7q20PfIUsfTTHZw5no
	 QTp+5/9/J9quud5BQWsn618Gy/3rLYvkSfmjvdGoLifJ3OdXSPLVx7eRKIVNwiMPsA
	 NcNj11dUcAqpRWdmsYnHE9HzA6eCJ4wcD0XQB7T0vOZo9MiGC7MueoJg+ZsC1N1FC/
	 jKxdDIvhko1fw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1F50040426;
	Mon, 28 Dec 2026 15:44:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D52A63C4
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:44:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BB9F36061D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:44:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Llxmlipabnhy for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 15:44:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DEA5F605F7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DEA5F605F7
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:44:34 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id E7D971A1B1F
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:44:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B443D60776;
 Mon, 28 Dec 2026 15:44:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1A20811550051; Mon, 28 Dec 2026 16:44:30 +0100 (CET)
Date: Mon, 28 Dec 2026 16:44:29 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org, Joachim Wiberg <troglobit@gmail.com>
Message-ID: <azKDgXrXvhtWSybk@windsurf>
References: <20261119075948.672535-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261119075948.672535-1-bernd@kuhls.net>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/nftables: does not need wchar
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
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 19, 2026 at 08:59:48AM +0100, Bernd Kuhls wrote:
> Buildroot commit d01461f3365aff8bffae9ee537716b86394bfcf3 added the
> package with a dependency on wchar in 2014.
> 
> Buildroot commit 5e3b150cc44d2fa6fee583af40118d44d3e2f52c added the
> dependency to nftables to the docker-engine package without adding the
> wchar dependency to docker-engine. This causes build errors:
> 
> Makefile:586: *** libnftnl is in the dependency chain of nftables that
>  has added it to its _DEPENDENCIES variable without selecting it or
>  depending on it from Config.in.  Stop.
> 
> As it turned out the wchar dependency is not needed so we remove it from
> nftables to fix the problem.
> 
> Fixes:
> https://autobuild.buildroot.net/results/12e/12eb8e8e6f91d4b8498b1d22a5a50da751d8df72/
> 
> A backport to LTS branches should be considered.

Not really because there is no practical impact on the LTS
branch. Yes, nftables has a dependency on wchar for no reason, but
until 5e3b150cc44d2fa6fee583af40118d44d3e2f5c2 there is no practical
problem, so only 2026.11 is affected by the issue.

I've amended the commit log when applying.

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
