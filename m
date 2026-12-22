Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B619606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aA1el1T3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 651D180971;
	Tue, 22 Dec 2026 22:56:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DtXkJlv7uaAN; Tue, 22 Dec 2026 22:56:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EE31F80962
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980208;
	b=oNJaDsTw9EbkfsoViaotQllPsnUzkh5nqxwIxMdCZs8ALlTy/QYG+6gAbCH5XYJ6fDLW
	 clTe7hR/fOBg6mLWJ/mYrb4X2/Irf8YqmuHr8vh4M7J4Oy97p/0SIXNxWhkvoACs4gHY1
	 D8lQpLryTCe3QkqMWmfR6HC/ZqcsPQ46glZ/r6/cvHoEvOBtQFiw/MlQZMye0JaFI2Co9
	 cDGBvDjUxWkoxovJGWEBk7y7IeoqS8U42tE1R4bGwStHa7b0/9d4/kf2/vI4jyp5DdMxi
	 Hh4gJCnwlSLpu8FUMwnJZ+qx5WI8x2d8UOjdbyrkmdEEK/Ti6Cd8tmzvJdruwNFUSNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980208;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=32IqCgvLDw/sA7ETXQPdxK5G2sU/OMdbDBNw7djEMbQ=;
	b=EZ74U5hg8fGxziLMvXnxRG4Zw2iSp23yZKFgqceIG6tJgwvrUK6u/QMoWkHkgeaK5elq
	 OECL76Qph6gPXqsZXSiRSh/0/LdO6OkjO8I3u1VF3mbXG1uF2M2Y7wqevm1IVNSAvggTn
	 CcuEcPQHIwFu8cvPpY97dFXUGsCRYaC3abULDexcGjo8R+ddyXX0lfy9aPY7tbxJ7DvDG
	 G6WWBDLiIL/GvMTcDwYbtZO2LRsMz2Lze1yk/ShnIFodFQnbi4YRNNHb82+gk9qCvXysu
	 IS3lPCcyQgz7lb2DlxaWsZJj+lvoX/bdT2VKobb9dd4WOsv5DJJiFFubnxfPa6VdiTg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980208;
	bh=32IqCgvLDw/sA7ETXQPdxK5G2sU/OMdbDBNw7djEMbQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=aA1el1T3qH8ganQWJnCB/xRmI7w5WEGM8p8aJn/nTxDPyWWCqLz/5cDFCIB5BKUCr
	 IOjlWV78IanTw+P/A4+uwyTSBR5up8RCtZAu5kkimN3F69OSQeKFs4Tp/5MTAA/C6d
	 jP5KS72W0Tst9vD30pt3h8BVQxUDtj1YgPgltZ5utTWZYgu4GpRBBUrevpqUmGeWvr
	 b2smvbwg4+VCUYIEYRSq1tGgawygl3Rn28ugEW97t9n1P1kkLgW2ABjhnwLgBrMSdT
	 vsGayFKNyBL1DZAByZppcI2G1kzRpwkfePJVwFNxSQ7Y60NVKt/ecND9dve7NyNKFA
	 ySUGenGrcOkcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EE31F80962;
	Tue, 22 Dec 2026 22:56:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9EACD75
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:56:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D9B2760A7F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:56:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lLoJAFCTn1UI for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:56:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CC03D6078F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CC03D6078F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:56:13 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 7E69AC0133D;
 Tue, 22 Dec 2026 22:56:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1DA7B602E5;
 Tue, 22 Dec 2026 22:56:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4672C103C0F83; Tue, 22 Dec 2026 23:56:10 +0100 (CET)
Date: Tue, 22 Dec 2026 23:56:09 +0100
To: Julien Olivain <ju.o@free.fr>
Cc: buildroot@buildroot.org
Message-ID: <aysAAn5Huaz3aiyx@windsurf>
References: <20261219134348.2584851-1-ju.o@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261219134348.2584851-1-ju.o@free.fr>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/kvmtool: bump to git version
 9d878d91b3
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 02:43:48PM +0100, Julien Olivain via buildroot wrote:
> For the commit log, see:
> https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git/log/?id=9d878d91b34fd091339ef2b3f5166ead6dd93593
> 
> This commit also removes the package patch, which is no longer needed
> with upstream commit:
> https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git/commit/?id=6aeffc7ad7adeee2f2a25fd862ae0c7c199d4f89
> "include: linux/types.h: Add 128-bit integer types".
> 
> Signed-off-by: Julien Olivain <ju.o@free.fr>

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
