Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2265606A682
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 13:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RZN/UgPx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 933FA80B53;
	Tue, 29 Dec 2026 13:06:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 29kBBClFwqkp; Tue, 29 Dec 2026 13:06:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B56B98081D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798549569;
	b=b6g/ICcqqvR7QF6McSIRZKETainZIZ1Ox/ZZ35UUToFZXpMoGkM1vtnOtQrQBfIZVo2R
	 Rit0NFRtAwUe2FimWzEYux9rbBH8b69zvbHl2BgiWULMVOA8i0MsKMEr0V18tudrKTqZn
	 bMO0zYsvKS/WZ64nLeeIYdUbh4fHUQbKcujE0fkvP1/EFzkWjfNWv+rtG2H525vER2wI2
	 yvIBlfxh65ObJ39I3HkrGyMeiRx+hNmDReVngnkHP3Sa9e3deg3yl70qdNFudDluEcln1
	 JJAlKz5EKUHpP3i7ZVFehaHG0OWtiUD05pCfiJ8+pmT6yBrLVtoHgJntHWY7l2Jyayg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549569;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=pIeMhVkpgFy6vaaB4nVl9dUYgGrRxTqsQ7r20DvjdEQ=;
	b=DWgYm/6TIVBWORT0a8KcjKhNno9+0RcxLe/vhRaxAaAEzUUvzM3cccmak2MhZAsINtOX
	 5r38li5wOkCUDdSV4Erszwt2bDc5YMaN15Ee/PWPBAbzAy1dg9Nt32bTSXO2v2YXJTZ0i
	 J5d7vxeG3ZkGSQQGQik69q8OsY7rweSB8GMAn5HNanSu0b//D7lQEHyBlsQvXnxsyn3Vl
	 yYEmWXo0pRt5EoMbJ5zP1k3gRD/vO3wp9RxrQLBZLhjivVhi94Nwb8vyx8ZkWfIFnK7Uc
	 MwcQAvFR2UbW7JylVzNtJiP2YzQL4GfJYUut9MY+QJ7IMws1ijlb6h7NQQrACmnc0LA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798549569;
	bh=pIeMhVkpgFy6vaaB4nVl9dUYgGrRxTqsQ7r20DvjdEQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=RZN/UgPxPq+DTfJIRdMet7ksGKBSEKgZmCDoRt40NBvTjA/3ZK1GThKdTxVB6V+4S
	 0S3VUqm/ygNLDdP+d8utUv2pvaw2f6K0cyJBtQembS1nZ3UPHfu2VMo+6CErUmwHM5
	 OFkqeXYDdU6gcp9HID+An8VshkhiRJxIivR43OFOtOGhiKjcb/xqFlEW1NaHrF/qMU
	 GdEZLYEi3tdbJFZwMjoXitqzq0FuJgl/2xNTtg8okgK4TeQ9RyhhQqIN8HqQnfHMgc
	 jHyNI9E1WwOpnpcq1/OIcln2ysYzLhGHY6aCLnVEVqrwcfpV0dmdJdbqUslHrT92UW
	 6NoySbkzCYJzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B56B98081D;
	Tue, 29 Dec 2026 13:06:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C41361A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:06:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C1BEA606CA
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:06:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lu-9M44H1MVA for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 13:06:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A481B606B3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A481B606B3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:06:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 631AAC17B69
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:06:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D709A60772;
 Tue, 29 Dec 2026 13:06:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D78091155006C; Tue, 29 Dec 2026 14:06:03 +0100 (CET)
Date: Tue, 29 Dec 2026 14:06:02 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org
Message-ID: <azOwLB1725ZL7iJw@windsurf>
References: <20261212161336.2260154-1-buildroot@bubu1.eu>
 <azOAvFJhmJJF8Up4@windsurf>
 <93ed176b-711f-4fd7-a761-8efd81d3c0c0@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <93ed176b-711f-4fd7-a761-8efd81d3c0c0@bubu1.eu>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/tar: install rmt into /usr/libexec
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

On Tue, Dec 29, 2026 at 11:44:42AM +0100, Marcus Hoffmann via buildroot wrote:

> Probably not. But from what I remember, I checked the size and it was like
> 10kb or something trivial like that (and if you have full tar that should be
> irrelevant) and there's no official option to not install it. So it seemed
> easiest to install it correctly, instead of into a wrong location. :shrug:

Fair enough :-)

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
