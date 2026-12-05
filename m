Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37EF8606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 10:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iTS9e5xK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E9AE660663;
	Sat,  5 Dec 2026 10:48:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rEBRwt0B9PnP; Sat,  5 Dec 2026 10:48:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 063F160665
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796467721;
	b=VPl9f3SzMDTPWXNhbLjtlTxZdmBoBf7LW7DY37mTC2zMGakrqxdOFgdfj+L7nCIonRaj
	 ldhVJiHM1SiLUOwFqKS6rLKPR4XO44XUjqdLdKPrMipN6rfoPgpL+huxfi0zrYoOebIdK
	 xGc1AZAWbAc3d0LxVPXiI+FDCnOO54Lay5zbhg0+ux9btM5gln3PiFf+sulIdZXVbWtGt
	 lQL76mXPlv9lpwA9xdG4j11MXJrmHT4jAU6NtbqenuO4q99kHOKdc5rRiealEX0onQF2g
	 2MtuXM9q11iDp9MaNA5HU60LBRGaxK0+6DzIJaYJjZnOqasA/rzzOaaF5QJAjlDtajA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796467721;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=8wMhSvAylxbI5x1YcEPpuNe+gGiYRR7EFZBa+mBWWEc=;
	b=mn/o/faoXJcXkBwXSvF1xfh2UEorbRrQq+jRzVX4ukP1TlbNRHD1c0xSC1p/0RHzTGCo
	 4negPYvrfW4XWGq+vulaiHt3VaWzmlqb8btwUSHw71qKTiFhUayTnxqc59emJL/89CyPc
	 qL6hHrWiRpu5TgAka2qtvwvCEtWuvtD+mrzH6guwl/cTvhbhs8JWYeqMoEgRBi/LxHL2R
	 uAKUaPdd9FFzhZc546f37gOObaUcoX/P/5cHjP4oVJH7ArCFJSW8UmnV2T7YGm8pw+N0y
	 aS1XdpUn8i5Aejibd8vC4UNZ7kJYu6v1i39vZCR1FYkwLZLkjXMsBc83aoIFSCvUWdg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796467721;
	bh=8wMhSvAylxbI5x1YcEPpuNe+gGiYRR7EFZBa+mBWWEc=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=iTS9e5xKXH+s+Z2NewYbZdjT6TAQTNrSJQTEfQWcVZhGEIvzZ4X1LvKwvHdbzV2om
	 eFNpUZCIRFQhX9dD0Y0HJztrYYUBGoJqudMA2KTS/Q5XcsVFLJGSdjh6YuI4xHE6Ip
	 IKDGHHzwNPSgsNcgEsrHQvY+bD0wQ5+HHOBsb+q6//g5K2n9cQweQvFOh6if+TQPgb
	 p+89I5DLgrw0Nk35VfkgrAbMJjEdJPTNDZXODEjKewgf91N8RLIT+WzLsXAKtC36fr
	 mGBowoRWAw4nrP8w3xh0XIjQO6DGr+yBwkIzpMNyjJVXEsH7paSiHGKsSjX7i8wRdR
	 JravjWjBzqoJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 063F160665;
	Sat,  5 Dec 2026 10:48:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A3082FF
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:48:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2BA2860665
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:48:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZjxbyNMXQD41 for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 10:48:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 98C8260663
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 98C8260663
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:48:36 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id B661878034E;
 Sat,  5 Dec 2026 11:48:33 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 05 Dec 2026 11:48:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 11:48:33 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261205090222.21171-1-bernd@kuhls.net>
References: <20261205090222.21171-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <aafded22ce03d1c9773111f8a922db29@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/linux-firmware: bump version to
 20261124
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 05/12/2026 10:02, Bernd Kuhls wrote:
> Updated the hash of the WHENCE file, due to firmware additions and
> firmware changes, but no changes to the redistribution/licensing
> conditions.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
