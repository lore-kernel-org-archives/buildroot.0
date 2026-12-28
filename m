Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0C2606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 15:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iZaHxTov
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F0BC540478;
	Mon, 28 Dec 2026 15:37:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eg_w5WzOt-8B; Mon, 28 Dec 2026 15:37:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C9E2B4046C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798472272;
	b=ej/Xa+z1243vTIDqukHE4SrfdBTH3CnSYGSEQbk7O8i+TaAkgo5LIBORH21E+2QGjHIp
	 IuxFXfjmI6/kVlai3ok5U5BJkskmQZeWfUrIclF2+CNx6pLtjw0n7iRt661lC7W1+dHEb
	 1UllLDmzFMEtxjjzIfLX1IKqYzXgOPx7TiQC//PRwA2ZGKmIrW34HmIOyEyjhKKN5vTZ9
	 /SX+vGppAfX0elPIMDxHpgLxM8tlCdbKXmI30m/oUKDrSDdPL/bS6CY0JQ644VgmxrKPX
	 jFMJA5OWzqQOEkykTx3ZdiVRBGdGVlJTw/tUhDYksBqjwsL4i7TiYMyO6FNbGrNvW6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472272;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lvJV2Qr3lmzATzI56CKRi6VquSi+8bphTy/BtpnF13Y=;
	b=o98C5HLFYK3+1FkAlnoYWSv1VRGTfyZ+lLPK77tNo+GvQZEVe5EPYkg5UiBh3ZLds2nJ
	 7OpyFFWphFb9XMQNXvytAyNZnMZiWFOujcc4tjZyxC5Eu9xZG+5aaa34Dw/VHncVgeavu
	 P/5akOBOpL/O0FKFkXqNIRM8LkRH7ALzSHRgwGRZR1GZ2BkyuvcwZFTkdEdyRQ7StG7gg
	 9QbqebuJg1UUg8QRoD2DmlbQJl19bncT6pYF50+0VY+RDDtrrX3wNIDG+H324cki7aPyj
	 eqPvNMn+Yh17Mr6MXMfa7qyIJh60+rYiyupUuqAUgBPyH+jNI1kQIHlLRRdiFyWQBSg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798472272;
	bh=lvJV2Qr3lmzATzI56CKRi6VquSi+8bphTy/BtpnF13Y=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=iZaHxTovwC1VFrHhlSX7htgk+mQRhKP4dpDiNIDcEDheBwkjLP3q0J8hyhRFBYL8l
	 yIYdxkv4RrJQLxPdXsDYyiismbXOUHh/vBFfaGsBi2zYA35/szqJLEkZjKTds0EfE7
	 /LXbumfTcMqrLHJ0IOyeWhmz38U153jlenJnJFs4MJ1IUt5huqxk9/5ZN3NkDev92c
	 DJ+yNZsIlgDNYUH7YiTGPGqM/61YHk01lXcTUb41Gq05tvpZ2Ivxu94sVVH2XIiFqN
	 J5/nu8FvKlM2pcInJddMmsTIrsWR1o6bhh8Naa8LukzkSWqmNLH3jzEpT0KD26tEa1
	 MJIYvE/ve2iNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C9E2B4046C;
	Mon, 28 Dec 2026 15:37:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EDC002FE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:37:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D341040142
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:37:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ALdIuexRL9vk for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 15:37:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3D2EB40139
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3D2EB40139
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:37:49 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id DE4AF4E41B02
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:37:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B07F660776;
 Mon, 28 Dec 2026 15:37:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2995411550051; Mon, 28 Dec 2026 16:37:43 +0100 (CET)
Date: Mon, 28 Dec 2026 16:37:42 +0100
To: =?utf-8?B?R2HDq2w=?= PORTAY <gael.portay+rtone@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azKCQ0hYsSSmF_uB@windsurf>
References: <20250124092554.1547973-1-gael.portay+rtone@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250124092554.1547973-1-gael.portay+rtone@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] package/openssh: list sshd-session
 server programs in help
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
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jan 24, 2025 at 10:25:53AM +0100, Ga=EBl PORTAY wrote:
> The server program sshd-session was added in commit 11d2ad3104
> (packages/openssh: install sshd-session).
> =

> This lists the sshd-session in the help of the server programs.
> =

> Signed-off-by: Ga=EBl PORTAY <gael.portay+rtone@gmail.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- =

Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
