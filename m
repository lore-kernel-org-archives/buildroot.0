Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82A9606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 18:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pyJmc1kq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8E0D4606BF;
	Tue, 29 Dec 2026 18:16:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OWndw_2ocOPj; Tue, 29 Dec 2026 18:16:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A3A31606A2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798568175;
	b=dW8Jz45kdGwvvrND7LcKm8GxwsxM8MamHOm//f+dSFgHGGbWQsLe/VpVdv1OxPz8hGoZ
	 VKHESEMptVdYV+8rMk/zu4Xjpn7jRXetYQySaw7NEqx8/y8sgmjCZA/YBFm1+WSeosVI/
	 SBITXA5XuuSQb9xs5saa7vs2uaL1bKrSqh98qm3uxKCtjlMpnvtp5R5EHB6UuZI0K21cL
	 EAEamjz+umx825i8boHAbe7HgzdK4XOi57Q2lbfMkv0AisrIefDxZtp7l85saw0lp5+Bd
	 RNiE5k+WiKl+nJANDqoxebjYTKBLzeQH5qsiHhzHW7sLNWQNI+n6ZTzT33MjUjMz1bA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798568175;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=0PeYoT9QaClSqmtqEL0uEAWPvMralAGS0wkvSoVRoRw=;
	b=smE/0jhJIsogzkoy8cp6BOhDfw4Y7dUz3YHPt3xn4XpL4c7sdDgJpAL05BWm7LzftnMq
	 eiGXb+VsHmWeSwd4/XqvYXZZdpFYqcrHznvkaqhXsWCyDxy9K8B+uGujE4C9PfVhNOJiP
	 OWSL7GYf72LCQocqfJZLjXHA+Z5CjYI/dxakxCEsAKMlZ69d7QophfnMNw/X9YQDekTbw
	 g0PhTVOAWLAt49Cwx+KJsT2SOaCt2gJwbN0xxpBSaIDcOCLDJsBYH5k6Eqp/jDMoUK/KH
	 vd/tAxzs2+wf8DtvJPUHdoR9+rGXQuneeNVgzTcvtPddjPEAZ24U9qUFWYwYDWAekHw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798568175;
	bh=0PeYoT9QaClSqmtqEL0uEAWPvMralAGS0wkvSoVRoRw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=pyJmc1kqSzZc0Bi+9cui9uFIsNGbayEukESc0xh9CByO7hp2e4YpMM/BM0JAMKJtT
	 xnhnR2DgGYJK3uU/uy743dnH1UL/reJ3a0fzvP7XNTiwKIxhZzgAANBrZYuJLafTzZ
	 6AqZWL71QHYom3tC2ZFyzNXZCYwyTNTMP33YQ8YxpQTwoASiAgMOxXW1oWnqIs6FrC
	 XChftrZ6L9aPm5dbpld5DB4sFh1kw5Cvmje+2hqUXQ2B5QRrH/nIDuQFWo1J2jpzm/
	 scgfwQ+n/3goCgCGTuN0DNxNOHUozGmz1LA1Ju++2AfRpRiqHdplY9mbWHNPkCe4DJ
	 YcA0bhqFj6uhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3A31606A2;
	Tue, 29 Dec 2026 18:16:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CBBA443
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 18:16:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C973660681
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 18:16:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CltdTd88VN43 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 18:16:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3754C60680
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3754C60680
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 18:16:09 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 9FAFFC17B46;
 Tue, 29 Dec 2026 18:16:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3D246604CB;
 Tue, 29 Dec 2026 18:16:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1815C1155006C; Tue, 29 Dec 2026 19:15:55 +0100 (CET)
Date: Tue, 29 Dec 2026 19:15:54 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org, Daniel Lang <dalang@gmx.at>, 
 Sergio Prado <sergio.prado@e-labworks.com>,
 Raphael Pavlidis <raphael.pavlidis@gmail.com>, 
 Romain Naour <romain.naour@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, 
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Olivier Schonken <olivier.schonken@gmail.com>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 James Knight <james.knight@collins.com>, Mario Rugiero <mrugiero@gmail.com>, 
 Adrian Perez de Castro <aperez@igalia.com>, Simon Dawson <spdawson@gmail.com>, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
Message-ID: <azP4hebqwmqlFFAx@windsurf>
References: <20261122210639.3933410-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261122210639.3933410-1-bernd@kuhls.net>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v5 1/1] package/fontconfig: security bump
 version to 2.18.4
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 22, 2026 at 10:06:39PM +0100, Bernd Kuhls wrote:
> https://lists.freedesktop.org/archives/fontconfig/2026-May/007334.html
> https://lists.freedesktop.org/archives/fontconfig/2026-June/007345.html
> https://lists.freedesktop.org/archives/fontconfig/2026-July/007371.html
> https://lists.freedesktop.org/archives/fontconfig/2026-August/007385.html
> 
> Version 2.18.4 contains a security fix:
> https://lists.freedesktop.org/archives/fontconfig/2026-November/007425.html
> https://seclists.org/oss-sec/2026/q4/779
> 
> Due to upstream commit
> https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/7643efb77552076b035d3eb506ca836ed4764ca5
> added in version 2.18.0 fontconfig now uses locale_t which adds a
> dependency to BR2_ENABLE_LOCALE and wchar that needs to be propagated
> to its reverse dependencies.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

This big bump with all those dependency changes was quite a lot to
backport to 2025.02. So instead, I have:

1. Backported the security fix, which really is trivial. This allows
   our LTS maintainers to have something easy to backport

2. Applied your patch. I had to fix a bunch of missing reverse
   dependencies (I have a local tool helping me to detect these, not
   yet submitted because its results are not perfect yet...)

Thanks!

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
