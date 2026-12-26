Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE60606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IYr2NvJC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6F2AC60600;
	Sat, 26 Dec 2026 22:55:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4unxFu57pjgQ; Sat, 26 Dec 2026 22:55:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 962F260635
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798325738;
	b=CVJBenF546xNgv/rc+s3nZxT7ncJVfZuCAhUZmOfTYUgFq8PWzZP4xvGlx7UtjkhM12k
	 JERTPKMutf/ftVOgYgmrDXsYiV5jU8pAqP+I3qxxhIuRDqwy2XlW23Af8Mmw1c9via9XO
	 IdR/J2yKSzYd063gPsWwQTFyoohwVWgqSK6eiNBopYjgRZoTQfvKaHXcnf3b+idKt0Q3z
	 UKX0rE9H/+s8O3I7uwB4l7gUQofuTd62LGISdC2FH7kS3AgoYxC+GEScn/qIHhScZ4acp
	 C3ofqnuY2L93D42Rfcpyl5aaHv3EQAKJSP0DEknCaS3O91H56R0QWNoeRmdJJXPwGfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798325738;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=eVZCzACSUyrpHimb1DaojLEl8Hz7Jk+sccSSPQXIdlE=;
	b=IDc4zj0sqBUlMzZT2841cwEgOXAMb+FeJ4xgryXSyQK/+EnZrJdQAgDIbZlC0aeNhWBg
	 u2kW4uAP0Xs1PXCcWpHg+6JqGme8RC5l1GndaFoHi6ITVQbwK7iZhU0YRfZuOeBtbxEzf
	 NAyndrTyptVD/j7tj6V0MOekFiTT75Xtx5yd8P6jYomp3Alys63N5c8Syvh0jrnpD/rbr
	 tyKvPJWfQIiDQm9l6ZDqc3LsNbnzofTJWE3n/Cu//6sdt0WDZ7W6VG9fopnU4e+VsCVbc
	 jCCm24V4mjIb9sM8n0q2PgwiF5TAbQmQBHoVLwboIX9b+mkuHJ3Kgru0XPSjsLHBIEA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798325738;
	bh=eVZCzACSUyrpHimb1DaojLEl8Hz7Jk+sccSSPQXIdlE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=IYr2NvJCevccbTnhL1FKxY2iZvdnDaQ55+h0Q3XsJVej6icaaCBkpht4pIAcpPaah
	 0r3ALhjEG+OMLniBDi2JPv1rfHQHgQ9Ke7UAUDvn6kKEhyUyLRYOWHD20GuDu3dVOd
	 B6fHaNOj4yIWoE9w4GGJKZJoNNhqF06BG4XBHXCm9g4UwUlVPsO/Pr1aM30VIq7sCQ
	 //Qx1QyqByKM4sig9dlKl6ZWW5NLptwyuRm/TgGLfaSuKVwF2FDecwjaS6WS8K7PCk
	 Yjl5qXZHiLr+44l/84PQWVYCQ1aMIoI/rQ3Q++/G7JT146DDqXOfjQkUMDhtxK6PHr
	 dhKw1DvhWbAGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 962F260635;
	Sat, 26 Dec 2026 22:55:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 111542A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:55:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EB5F840564
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:55:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id klyWstXMSQ64 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:55:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1C4934052A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1C4934052A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:55:35 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 00A47C072AF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:55:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 13DEB608A6;
 Sat, 26 Dec 2026 22:55:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B64DA11550051; Sat, 26 Dec 2026 23:55:32 +0100 (CET)
Date: Sat, 26 Dec 2026 23:55:31 +0100
To: Peter Seiderer <ps.report@gmx.net>
Cc: Marcus Hoffmann <buildroot@bubu1.eu>, buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <azBFtYGbTGc-053C@windsurf>
References: <20261211120222.207691-1-ps.report@gmx.net>
 <dcd7173e-4749-4424-bced-21e28d6d5945@bubu1.eu>
 <20261215103904.737ac0e0@pc-1>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215103904.737ac0e0@pc-1>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v5] package/libressl: bump version to 4.4.1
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

On Tue, Dec 15, 2026 at 10:39:04AM +0100, Peter Seiderer via buildroot wrote:
> > We have no good way of depending on a specific binutils version though, 
> > so that's annoying. We disable asm only on gcc <7. That would exclude 
> > the old test-pkg toolchain and roughly approximate the binutils version 
> > this starts working with. Then add a comment explaining this hack.
> 
> Thanks for review and suggestion, would like to change it in a follow-up patch:
> 
> - do not spoil/invalidate the current Tested-by
> - according to [1]:
>   "  - Enabled SHA assembly on ELF AArch64 with CMake."
>   so no `regression` against the old version, but a `new` feature...

OK, because it was a new feature, I agree it's OK to keep it off as
part of this bump. Shouldn't be too difficult to add a configure.ac
test to check whether the toolchain is capable enough.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
