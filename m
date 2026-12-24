Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE31606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 09:08:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HPHdf/bR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F166160B67;
	Thu, 24 Dec 2026 09:08:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uQJKDXIWpxqH; Thu, 24 Dec 2026 09:08:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0AB2C60B19
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798103302;
	b=YJaECz8qU81N6xwk66kJ80901Syx5eJNSIxD6QwhxG5InMJhjQY8SkFXBKAy9GSGOG4L
	 1ICfidZ9yLd3/4f891sLJst8yXPYP9CCI0fdgIZHFF+SUElWDk8hloc7sx19/Yaa3ps/V
	 q+/8YPcbcDXMNZvm3Nhio9br5aedZqHu5hGEf8kwCqy41Z0/D5RcAthvBWn/jQCh6goLd
	 RKgFQo+KC64Bx3OZxFkp8qJAy8naMrU1Q+xcDNRKnMpFTp7pYx9JjBcFHBuqQk1Sr3rc6
	 xgnHI4acCSnKbfiNzoIFs+KZT9hHWAE8MfJLNqeU7kTiDHJz7gDde/iwhVr2pCGVD8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798103302;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5rhvxfR7RxHkq4aEg8SPg/rfq83jp4VkKS7K0WizxYw=;
	b=mMITp94Td4l4MWmmROmi+JgTVqEpq+TlTnOr7OKVQd+uu1ROhabW0tRwrpswdr8WGDQN
	 1047oGOwdJyqKYOFs4Hr/ZyFqKIEjZNvYg2P7O6W3RU2ETSU5HoVt1dPXhfQHRB0/fv4L
	 0QMaMUPkvLcTCEaON3/AdJSRfjbywld3RjddSjEdkmD697dj3cc3T3NFND6D9yQEaEj/v
	 QUDk1/buTSwfGafCTXmI6yY/VpnF+KLY+qDrT3muOpgOvnvzWm/bYkgngA9CH2B5qvxKr
	 l7tYR3oGRFVqcQPx6wYpIlKrafVSVryaeKBZ9aKotiFdFOrwKqdQVX8EGAQJcPPpKJQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798103302;
	bh=5rhvxfR7RxHkq4aEg8SPg/rfq83jp4VkKS7K0WizxYw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=HPHdf/bRi0c07O7NHsIT+vCJXsuYihwL8inCFyZntgmJ0h/wrkIndz6e6YAWiSnDW
	 4CnN4IxYpzEjRFydiTcGulRUyVRDgH9E8yGYP7T34hQhvAN6DHdAzzPmOnuwPEEk42
	 PiEFgqSoSHoAArCyymltSGPLfk5wRM/EEd1LnxaSh6S4gg4hanj7FrPfc4p1zO27r8
	 8LOfKgcvyXu8GmyHQqg5R28I0X0vBnetMMqtM4HqbdMz2Cnn6a13vhC62cgDFrnMJz
	 Oui4P3+HDMH9PFG4XRSKFy8goHW7yfXpP+OQODPsx3zQl5mqSaKZMtlsF9shiQvOaw
	 AakQciQJoVj9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0AB2C60B19;
	Thu, 24 Dec 2026 09:08:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AA85A75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:08:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9C39B80F33
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:08:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5e-viBAm1sc6 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 09:08:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 90B8F80F2C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 90B8F80F2C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:08:18 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id CA711C10B45
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:08:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 991B7604ED;
 Thu, 24 Dec 2026 09:08:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 38A6B103C0F9C; Thu, 24 Dec 2026 10:08:15 +0100 (CET)
Date: Thu, 24 Dec 2026 10:08:14 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Francois Perrad <fperrad@gmail.com>
Message-ID: <ayzgtewowEYhnNJ5@windsurf>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
 <e9b9c4073afdefcb15367c159db2308951b716ec.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <e9b9c4073afdefcb15367c159db2308951b716ec.1798058051.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 07/10] package/tekui: fix build with Lua 5.5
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

On Wed, Dec 23, 2026 at 09:34:51PM +0100, Giulio Benetti wrote:
> Lua 5.5 requires a third argument to lua_newstate(). Pass a seed from
> luaL_makeseed() when creating the interpreter and keep the two-argument
> call for earlier versions of Lua.
> =

> Fixes:
> https://autobuild.buildroot.org/results/2b31b95df8772166cee408b507fbefe4e=
88c426a
> =

> Fixes: 9c8883c6a8b8 ("package/lua: add Lua 5.5")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks. However, this package, while added by
Fran=E7ois back in 2016, has no entry in the DEVELOPERS file, and has
seen no upstream release since 2015. So I would be tempted to suggest
it to be removed. Fran=E7ois, could you clarify whether you are still
using it, and what is the plan considering that upstream is pretty
much dead?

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
