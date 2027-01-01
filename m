Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB0DC606A697
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=C6cy9ylr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 850C5406E1;
	Fri,  1 Jan 2027 18:17:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UkLLKBH8M050; Fri,  1 Jan 2027 18:17:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 49A0A407F8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798827439;
	b=VYufiX+auxbNlKqF4hRAaU6tEhu4pB4wB58dqGvuQ5IxK018THC8YukCxcF3/KNdmeTO
	 jkgdF0VGz+z8Q5XO4ifIAfdyzq++L4EDLf0mtPqBh2QTHF6TeQ87Vy5q6nh2ueTdrHKxS
	 cE/j22f+eJfpd5wzz7PyGzRRR6xfEhn4O6K6bYYd66/jWTz3cqGfuaqub9Wml0gnG6iN6
	 fzR+7PgEh3bmq2EHERdTJTldsadb9SA0xNzu6BSLWfeRHpse3QDcJTkbsOuaEdW5tAznv
	 Tya1lZtx8Db7DkCL/mNSK+/j3cmQYL0o83Qe14Ir2cEluxaPlMFtF3vi8VfYnuQ+fdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827439;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=aIwgULVB70lIQRWLLaOGq8AqafXl1dM8y7r6npIIusw=;
	b=SLcAXdInHSCuTg42kdvb67T+0Zb8Ry8fbDPa43o73QuSNVgVbWo0xGASNtSFjqX/Kwrw
	 bVc2Z7xoJZU1yAfKag3yTEuuvSTVcQZ+KYH1l4NAuF9IRiF2Wt4y1/vk/Ys7aYC+mHCxE
	 ZKaznvs/p1y6o4yUDMQK2T0R6DZfiNUIUi/42j1Bhvy7nRo0943jzgTzN3NUSyXF0Z+uR
	 OpQaQZkJcP+f2WLKHT2F/wBqpkfRYnCluAMgvxQICc+BNAzILKg/hPX8iogF42WwcymFP
	 sJC1pc4bR1pydwNUnc++Yi90L3galkNeC34rwmbqGa57IpVVpkBRgxHn/ewuT2xtzHg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798827439;
	bh=aIwgULVB70lIQRWLLaOGq8AqafXl1dM8y7r6npIIusw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=C6cy9ylrDEbpRKMZRF9oztLCjWtdjYVZ9ay2gyM0GEcEJlA+o10XTBhruOdOn/9QK
	 m7Eh8IDxpBno1T++wnOw2T68Ku08vZACdttkLhW+Lv3fe0ewTR6IEppNUkrqv07hSh
	 EjJrSD/JJvm+s32kKMf/HQSQlb+PLvfT68fTJvwF6sK7knh6FZIb4SflZ5+0uIQhpE
	 yFE1lehfjjiUpdwGD27BhoMZ5xYFxs4MGV9mnN+z35VQk50gSWwL+BF04O+ZDbwlIL
	 /VuFZDH26RKzr+AHXRHi6mtGzQlZuiLxnrafYRPJ38bvssccZN0xrNUIT6eFodYmbw
	 8WRU0sRaFayUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 49A0A407F8;
	Fri,  1 Jan 2027 18:17:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BB667106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:17:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9F65F60639
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:17:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5l7NYeCY5Aim for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:17:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B3E7860618
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B3E7860618
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:17:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id AA3D3C63445
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:17:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 95F07608D0;
 Fri,  1 Jan 2027 18:17:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5633F11550051; Fri, 01 Jan 2027 19:17:13 +0100 (CET)
Date: Fri, 1 Jan 2027 19:17:12 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <azftpQt4gHnQASPK@windsurf>
References: <20261222083950.198742-4-giulio.benetti@benettiengineering.com>
 <20261231151626.2497602-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261231151626.2497602-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/python-tinyrpc: do not install
 the tests package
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

On Thu, Dec 31, 2026 at 04:16:22PM +0100, Giulio Benetti wrote:
> Since version 1.1.6, tinyrpc installs its tests as a top-level "tests"
> package in site-packages, so the installation fails when another
> package has already done the same:
> 
>   FileExistsError: File already exists: .../target/usr/lib/python3.15/site-packages/tests/__init__.py
> 
> Add a patch, submitted upstream, that excludes the tests from the
> installed packages.
> 
> The problem exists since the bump from 1.1.4 to 1.1.7, so 2025.02.x is
> affected as well.
> 
> Fixes:
> https://autobuild.buildroot.org/results/eff158b820ca588bb9312f1068102d550ece9634
> 
> Fixes: b612a5e25c58 ("package/python-tinyrpc: bump to version 1.1.7")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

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
