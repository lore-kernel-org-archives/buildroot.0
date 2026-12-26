Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A126606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LaDA9C+s
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 508F1605EB;
	Sat, 26 Dec 2026 22:39:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PnjwfBVIxi4r; Sat, 26 Dec 2026 22:39:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 80AEF605F9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798324749;
	b=IpAAIueXVyMGI5ahJ9tTL0mYZUwi7vWI/ThcPdD2Kt46+ekSTCpx6i0Q7S9eUEc/QrVL
	 MGymbru8qofJ5A4PnOzXXQObUu/kD0YJc3jbXxp9p3Wxb2hXMvSYj6Kyj5fC87sjVBqGG
	 uNjxTfGkzNMKfIjw5Wx9tm0Dq4tAWF4Q12dZaQoCp2J6McYsYCJTHnt1GrMiEnR6Kv+XL
	 IbTpg9j0CRMOOEHASyb4LE1N4pYBsCSho3l4m/u3NgQSN20lfUoOPpsjYD9eI2ZWj+HiG
	 +mG/bIhVGxkzoShW01hL+ammA+QIKMvpsHJBv8Vle0/eXgIyAlK7ZFijiJiHHbBxQNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798324749;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=BBgD/C3LAmvIt/CvZyeUNnB857k1YJbsvT/Vg0e++70=;
	b=bIBYeNkak849xa3lykRYzdflo7zgzc6itUof+1n5g/FtouLAYeoBTci85HIpzjzis1u2
	 kj4FvWPfNvSovvIUyFtiqL/KXsH6qCF1ibQMW75EQKqgVoiWBLH/zgG5NlPoNAehfeSQn
	 zNiwXXeyg4/351oBvIQthb0SjaWUq0Z/g81jClheTjM9skOwXDSCo6YmsRcPdL5z6JtWR
	 JQCmKO84fPXob8Kj5uA1NHaxcj3+VWQslc3E3TlqeT3vTuzqbTDSTb284ilupCBCshe6E
	 dsMfn0FC6CpKKtczN/DsMKUHSPmayx6lys2n8jdURcrKjpiKjgYRy2hA4g+RYtwn/Pw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798324749;
	bh=BBgD/C3LAmvIt/CvZyeUNnB857k1YJbsvT/Vg0e++70=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=LaDA9C+sgplH5nVh6SCXRTLd29q8LRcGmA7eT5CSw/Wavsy0oT6E5kUnXxASaQEh+
	 Dp+1rEriXaG1YPiq/T0slNpNOzPJylzwVAkVeKEUTirNr3m2SA4F0H3j1Otnl7D82t
	 3Lynnt8Nxe41TvesKRhzghExXJVSBoK0wxeYaPmKq2efION/UJTDdy8h1R7EThaZwj
	 X2FmoEmv17NSXLE+maz6T/aZ5sXiC+QmgdZUmZZBXoT/ZveFUdOrYh0giz43tsE7On
	 TmnYvoSQ0QI7UrQNODqWwDk637OEjg8L2tRYr8mL4BXhiZDZiEuFMnGdrkzzmfzp7T
	 4N5MqFh47EDKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 80AEF605F9;
	Sat, 26 Dec 2026 22:39:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B571343
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:39:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B2A0C40087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:39:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zIN8NcLyk3R2 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:39:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 460F740068
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 460F740068
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:39:05 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id A10B3C072AF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:39:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8BFD0608A6;
 Sat, 26 Dec 2026 22:39:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9F22111550051; Sat, 26 Dec 2026 23:39:02 +0100 (CET)
Date: Sat, 26 Dec 2026 23:39:01 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azBB8jsOCgxw6MiX@windsurf>
References: <20261030091538.1773417-3-angelo.compagnucci@gmail.com>
 <ay73U4CKcoPlP9KB@windsurf>
 <20261226134551.3423936-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226134551.3423936-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 2/5] package/libcupsfilters: new package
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

Hello,

On Sat, Dec 26, 2026 at 02:45:51PM +0100, Angelo Compagnucci wrote:
> On 26/12/26 00:09, Thomas Petazzoni wrote:
> > > +LIBCUPSFILTERS_MAKE_OPTS = BUILT_SOURCES=
> > > +LIBCUPSFILTERS_INSTALL_STAGING_OPTS = DESTDIR=$(STAGING_DIR) install BUILT_SOURCES=
> > > +LIBCUPSFILTERS_INSTALL_TARGET_OPTS = DESTDIR=$(TARGET_DIR) install BUILT_SOURCES=
> >
> > Could you cook a fix to be submitted upstream to make this unneeded?
> 
> It is already fixed upstream, after the 2.2.1 release: df7e1e70993b
> ("Makefile.am: Only generate test_text_lorem.txt for make check").
> I'm sending a patch that backports it and drops these lines.
> 
> > > +# Ghostscript and mutool are only used at runtime, through their
> > > +# executables, as is Poppler's pdftoppm, always enabled.
> >
> > I understand what you're saying here for ghostscript and mutool, which
> > are handled below, but I don't understand what you're saying about
> > Poppler's pdftoppm. Could you clarify?
> 
> pdftoppm is used in the same way: the pdftoraster filter runs it on the
> target. But it has no --enable/--disable option, so there is nothing to
> handle in the .mk file. I'm sending a patch with a clearer comment.

Thanks for having provided patches for both topics, I already applied
them.

Thanks,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
