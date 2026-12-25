Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9801606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 20:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gZ3ry/oB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C9DD6064D;
	Fri, 25 Dec 2026 20:27:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KpwSjfNDZXzA; Fri, 25 Dec 2026 20:27:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1D27060639
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798230455;
	b=nuLxah/LjSp4VuoYhwXq26xkBCH/uARr/1CREn16g6neMTBgqui0sCPXMxwGwrAcqS0c
	 7PhCU17Mp02rgvFSQrPGkh3genFOmKM5Dyx6JsZa+KR3BnFGQbziuo5gOR15aECvqWol6
	 k3xUZUmtlBOBZV8uwCfC7oiEkNFts4HVEVMOEIeQFQ56rVBkU4YDn2gS3X7Adi7xLzg9W
	 GSt/gU0It7Y7lrGOH2WiCTWlcU/Pm3ploBj4O2jthOIrddCOuDPMzC34X5yVoh4CSOax7
	 Nwcq3d2Uoekvr8iG5uB4Y4zvNFnUza+g33o4kdseC4zY9rPjvUnX/ANIo+H2ZAEVdaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798230455;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=uh6zvGuezT77tiTUJjVJjqgPxOv5p324q3WdXGy17Og=;
	b=aAXLO9bFLg7A6WZepSUoQpDrugT5B2cjPn4jQm5rC112PhnVnI2hMVwnnxkKb9ziFB2K
	 jeqUpXtVYDxbO3/ggnIZceOhJEfThJmnCBvIuLsLcSr9YNpeSfqBLJYpgSlY+Y1ePneJz
	 qZEp6orXNVx5LMmm+4RJdMz5rxRB0aX13AGfiYIUaw8t/KE9GAcKD0LEOv42S4EiJzTcT
	 ZZXw/NTv2bceIGHlxr0SjRuh4oPGPWRzWLgPmXeadEpnzKEa1y6A08TrajugC7BuoDnuL
	 Fl8WwUI+m5isgod2Vg/MWJsfyRftmj0jgkJhQknZmuwPxoF1vjOuKYIgLm1fIqNSXXw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798230455;
	bh=uh6zvGuezT77tiTUJjVJjqgPxOv5p324q3WdXGy17Og=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=gZ3ry/oBwiLd68dysuVupUvwNBS8wOuf8OmeOegjOAPHZBsMMTtdp1JpJvujK3V20
	 1M4ZekJhtTDwaMcgSwb/LrVPgvnI829gd5MEOaCQjtzam2q0m3dcb/gv9Ich3epVPS
	 9JKB17kdqj32XfQfIkjLxC8xufm4dJR38QoBTTX0uNcmx0dM8CmJpvHYTNdQRmUkNg
	 hh52yrTauD1Exja+QSWZI+m4RWegAsZ8WWEPDXtadvJ836juU+I242nBLguhsppdPa
	 uHbo3sOUzFjjwz/j+o63B490hKStlSEwEAnKge8pIImmnQtWagybDoh9AB6A5wTWoD
	 MBizIbpKfydCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D27060639;
	Fri, 25 Dec 2026 20:27:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 89A20345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:27:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6F59A400E5
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:27:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zDEEnm0dm281 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 20:27:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org F08C940042
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F08C940042
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:27:30 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id A47581A1C15
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:27:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 70DCE602EC;
 Fri, 25 Dec 2026 20:27:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 13F3A11550051; Fri, 25 Dec 2026 21:27:25 +0100 (CET)
Date: Fri, 25 Dec 2026 21:27:25 +0100
To: =?utf-8?Q?L=C3=A9o?= DENIEUL <leo.denieul.yoshino@gmail.com>, 
 buildroot@buildroot.org, Vincent Jardin <vjardin@free.fr>
Message-ID: <ay7RMfdjWjMCWKD7@windsurf>
References: <ay0vS32rMDF3xP4x@leo-ThinkPad-P16s-Gen-4-AMD>
 <ay65uZlDboGbZ_LD@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ay65uZlDboGbZ_LD@windsurf>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v7] package/qoriq-cst: new package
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 07:47:36PM +0100, Thomas Petazzoni via buildroot wr=
ote:
> On Thu, Dec 24, 2026 at 03:42:19PM +0100, L=E9o DENIEUL wrote:
> > NXP Code Signing Tool (CST) for QorIQ and Layerscape secure boot.
> > =

> > Signed-off-by: Leo Denieul <leo.denieul.yoshino@gmail.com>
> =

> Thanks, I've applied your patch, after making a few changes, see
> below.

In fact, the way qoriq-cst installs stuff is really bad, I hadn't
realized that:

- It installs stuff in a subdir of bin: bin/cst/

- This breaks the RPATH checker for host binaries

- It really installs a mess of stuff in bin/cst/, with not only
  binaries but also "input files" and other shell scripts in weird
  directories

So, for the time being, I'm going to revert qoriq-cst until these
issues get resolved. Probably you need to contribute to upstream
qoriq-cst a less broken installation organization.

Best regards,

Thomas
-- =

Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
