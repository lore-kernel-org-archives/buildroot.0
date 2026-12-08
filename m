Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCC0606A330
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 20:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fyGlMoW0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D0A0080A06;
	Tue,  8 Dec 2026 20:55:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wGHAdNS02X-d; Tue,  8 Dec 2026 20:55:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 08FA380984
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796763331;
	b=FRqb5sDBcVB7ewvaFYjmWB5/tVEOZJPMGvXEoCl0L0Nd8t6HEFoV6bpHhZoVg3oiioxQ
	 GL41pyxgjgYkit/z18oFsmywgTs0sDpo1XwGrC7/PoGUvtTqPWQsOdmikPKiTV2bTbG56
	 +fikLwzhZQ0co0hjh93Nmkihv1WZQ0+cH6vIWyaIbfNSuJU4dMQ43Ic4bounlc1g1UFsD
	 9Zhgk8pRCawPwg4mDW9nuZTMrbnbaBHrRQVDolui9ew1ZciMUMRx1wZ++mZCnd38RBPvh
	 V1e4b57Ja3NQxlgQlGVJutcwz+8Gt+p8i8O2LhQ7Rx0is1btSco+Uk5gsQPP/giAtzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796763331;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=9WP/sMM92jrN3iXihJI5okShd6bl5GH+FLloh5f3BoA=;
	b=JljXaalRA1OKik4Tx+9/MrJMw5+gmaBlMfV9nkzarbMhcA5cQSUlPOAaeoTitfyYBcIA
	 X64/85RPShII9EovY1eZXoG2scq9+z5n86jRyaHa/Fqdv48imuYWFU+mXENptQ5J8VJCB
	 pXHKd5pWi3EXMmDhohW0WNVdMsTgM3uwnnUEPMWlUFw6Kav3Rnvqy/AOJE512opMydZnj
	 a/Io/7sE1xQ9E4pJQtvxwiSw4Y0E8h4/LQpqKUab9HOQY6qPEVnt/C6qB46Q+dSZE8AFS
	 5egbe7X9fycuNZVbCum0dSb4PgY1B6gVH1QxlAJs5WSYj6PYZNfF5/omuhcK7pjDZzA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796763331;
	bh=9WP/sMM92jrN3iXihJI5okShd6bl5GH+FLloh5f3BoA=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fyGlMoW0IRkdGVMV1ZusXzf7cjRqqG5Ie7rzwEUap11Aku/DvolRPsyTB4wYOwHbc
	 noxPwRfd1eerHcMawdBwlHAE+RcZ6vip0tCsFn/W6rAvdP2QQuHBl02GBepy4LRvUM
	 tPeJZMPXjfvuTRvTEag/DHw8DIdwXsgdc+iCoy2LzrH389aMgVc4tqcYzU16zmTD5c
	 0/KFP0fA0fSI5+Eur+Nfrzla2mBRkSfTrc/kGN9OOIcEzpsrq2HErhjl30A6P4Kc2g
	 ajUtCjNWp5ttK/98Gb0p88/0Za466LeYQ/4MpSLL1h+Pek1Ab/OIxEsHp5M4scj4Ah
	 U1XN2X1auHr1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 08FA380984;
	Tue,  8 Dec 2026 20:55:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4437318CE
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:55:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3687E4056C
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:55:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dbu8UwTyHoZE for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 20:55:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9A88C40562
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9A88C40562
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:55:27 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id AC4E32003A4;
 Tue,  8 Dec 2026 21:55:24 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 08 Dec 2026 21:55:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:55:24 +0100
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261207140302.352381-1-dario.binacchi@amarulasolutions.com>
References: <20261207140302.352381-1-dario.binacchi@amarulasolutions.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <8faa09f98c35e256dbf3c67e23339893@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/atf: bump to version 0.27.0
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 15:03, Dario Binacchi wrote:
> The release tarball was generated on FreeBSD and misses a file
> required to build on any other platform, so add a patch providing
> it. The fix [1] will be part of the next release.
> 
> The hash of COPYING changed due to the conversion of the file to
> markdown, the update of the copyright years, the addition of The
> FreeBSD Foundation as copyright holder and the update of the list
> of relicensed code. The license terms are unchanged.
> 
> Release notes:
> https://github.com/freebsd/atf/releases/tag/atf-0.27.0
> https://github.com/freebsd/atf/releases/tag/atf-0.26.1
> 
> [1] 
> https://github.com/freebsd/atf/commit/bffebd59578e5faafcd111c31ccebdfaef622924
> 
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
