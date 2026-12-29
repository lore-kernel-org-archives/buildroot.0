Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F4F606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=h4mjsOsB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2953580C04;
	Tue, 29 Dec 2026 14:10:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ofhkKFx4avLL; Tue, 29 Dec 2026 14:10:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4B95980A88
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798553455;
	b=pErI2SECmVY63U2Cf3SMrHemdmheou5Q9hYty2Koqf305VRnJt350Oi42p/pi3twwP+H
	 rYc5jnzu8TaGBwK+WePQPXYFkX0t2vVpAnb+Hdpx3smTwKN6bo96JYxCKfaFp3KQ/ut5c
	 +LdmiMeNL6c+gPZx6XX9YS+FUhvsF4uqUHKE1Bp3LcLnXuryX7+jjoWxWGtH6oOMgqVBb
	 IZF00XqZUmYugpkhDVdIRlLP390AIjlBLmZGujiopdC2Pnj/4Bc57NRXD0RCz+ftLE9t+
	 ZwNo32M4+8Cio9LjZNGW1sw1AshdsAcQHhFQ5dajbHQ+Pllq4+F23qkjXiHZwJDDyOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798553455;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nRQb1tjI8tkD2JmJ3UrxofN/B7bxAXsvLtp8j7To8FQ=;
	b=XmD78nYg9hoIj9Lw+YFG7NiyH9z12rV4z0m/8NNUz3O60tKh2gLbZSU2HXsTcG39VAbw
	 BAGIHki0Ge3xNQ35BhYqQ88uod7iXgiSG9qgl3C1mrHgWAPWUuqZJ8vfyD9o+OVtFf4sX
	 6oMximBPIx4NSbXngoueyikPkNCNj9TAschHgfAuKAfkmBxS3wDOwmYPEPfcIEYGatfug
	 NkXwdFQpMmlHHQsIXXXbrdsCBVmo2X4AVeqmfNIMNu9uTLppVgXtLJo1xFiYbHy1cg8cb
	 gIe5zZHyPMCiLLxKTSRiQrnbXibaT98ic4TgxGYecwdOo+kPXxB8LZYQkMWSLhbIhKg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798553455;
	bh=nRQb1tjI8tkD2JmJ3UrxofN/B7bxAXsvLtp8j7To8FQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=h4mjsOsBv/+o+2H4ZJt2vg2s00cSwKIeq6/jd9fLerj0AmL0bVrpIo21YE4J+7Few
	 k6uNyxpW09t3JJyCBY+moxdCV4VmLNs5Q6pWQ5bmddPwAppqaFc1DJtdeNNjONvv59
	 MoQPRgiPV2de0Lzdw0IUKR7ljKyN0KVigsXIX8xv/jsXUkE6OxhAiiCm/eoZkmN67t
	 q2E5+lYfuX0rMJ4iyi6KG86JnSYIa86jiFiNcefMSeLuCMnI7ArDOqd/bATgfOochf
	 WSTkl9Kwa3LGeMPTR5hVN06O/QZmfElB4Xne5X2upBGJFJuFUZ9KOwJQEgXZZCodb6
	 K7MKRK2VRRCLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4B95980A88;
	Tue, 29 Dec 2026 14:10:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D04CA1A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:10:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B688C606B3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:10:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DfG6LdsiJtMv for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:10:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9DE54606A5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9DE54606A5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:10:52 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 95A324E41B27;
 Tue, 29 Dec 2026 14:10:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5C1A260772;
 Tue, 29 Dec 2026 14:10:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F02F71155006C; Tue, 29 Dec 2026 15:10:48 +0100 (CET)
Date: Tue, 29 Dec 2026 15:10:48 +0100
To: Han Gao <rabenda.cn@gmail.com>
Cc: Robert Nelson <robertcnelson@gmail.com>, 
 Kilian Zinnecker <kilian.zinnecker@mail.de>, buildroot@buildroot.org
Message-ID: <azO_B58wrTksMt2b@windsurf>
References: <20230821223337.9402-1-kilian.zinnecker@mail.de>
 <20230821223337.9402-2-kilian.zinnecker@mail.de>
 <CAOCHtYj+02YWQy7pTPwK=LH96fW4cRgPhXS0cE+CXHNmwZtL-A@mail.gmail.com>
 <azKIDxfUusBm-AgX@windsurf>
 <CAOCHtYhcKoEokiG1Vf6sL7Pi8+DYiFXT8nzerkwXT-3Tp2w3aQ@mail.gmail.com>
 <azOpdsrWc-bUMqer@windsurf>
 <CAAT7Ki8Fpss=nDeuG3KfvC=ZhtiDxOaz5TH=nL0JE0TYZONCvw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAAT7Ki8Fpss=nDeuG3KfvC=ZhtiDxOaz5TH=nL0JE0TYZONCvw@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v1 1/2] package/xuantie-bins: new package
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Thanks for your reply. See below some questions.

On Tue, Dec 29, 2026 at 09:01:30PM +0800, Han Gao wrote:

> aon source:=A0
> [1]https://github.com/revyos/aon

Do you mean this is the source code from which the firmware at
https://github.com/beagleboard/xuantie-ubuntu/tree/master/bins is
built?

> Regarding other binary files, I have consulted with Xuantie; they are lic=
ensed
> under the Apache 2.0 license.

Good, but we need more than an e-mail. The license file should be
added to the repository from which we fetch the code (either source or
binary).

Thanks a lot!

Thomas
-- =

Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
