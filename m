Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C867606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 13:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PwSpPKdD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0AC51606F1;
	Thu, 24 Dec 2026 13:50:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OW7-8_LtFYT0; Thu, 24 Dec 2026 13:50:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 33098606D0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798120244;
	b=AWoFQZAn8WAYVEPizboSdRsPgk+uz+TI1lcGKcy3wLpm/9c5mjDEGoOXQYNcat4OPXx8
	 ejfCRGUgGsJiF/dntFioqvsKOlMak9y3f1Dwfn+iMZDgzfIpDXpWJIUflRSdZxHjJMody
	 njGU1lmgRW3nm/QABJx5miWsSQvUeBVDjwhPiUwGJ1Mm6WAc2OyEIX0VLktNb44x/pPzC
	 qJuFDoNZiSZTcgPUpnBSl/SHcy+hZfD845aiwkF0tnZY2Lk4UIA5cHXas1Ev2PBYRJQ5l
	 qUuMVIinLjongxWOzJR/hABIcty9tLbFBvLNBHdxpIY8bAhn3VEy00CkSTMuZcz+MJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798120244;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=36/yL2hoT60fZBPEPSo8rID2klPeT9vDz9Q6bogSC84=;
	b=kijjgVGD3rMLAfJoTasyRw+PEWAu0F2y4Cn2vAL24DzelMANOfknW8dIKYw0L/RvlBbs
	 dMSpcw09RwRP7qo5O0BZGhMco9ZroSpLw0JUJTZgCfEJZ1byBuD5PnAclyJRq0Zz56pIB
	 hcQKBKdgniW4DWwMJ8Fm3WN+MruGXuzYa5mJJm30obCQEHHY69g9PguWa4kylvvHfl8fG
	 IQjEoDOZfb2kTXIGtKIWehGgLYSBjs/PwmbRhfsU0e53AaxSrFlFXEJBp1Mcd0EXwgR3M
	 UDBVdY1tBYoAZX6XMenVbf6sys6xoEU5aDth+Ye8UQYl4KDaCgXdZWUWiCgZ5JUqxvQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798120244;
	bh=36/yL2hoT60fZBPEPSo8rID2klPeT9vDz9Q6bogSC84=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=PwSpPKdDFnue0eDtoIg4RJdmIzQWSku4Dk6UV1dAekhczsAAOqjU44ynKBhELe8U/
	 6B3KuOiasQAx8Ev7Fd7Bv/7L40xm94ZUix3tQaS8iuZmMG2UyopDFkBh1Mvq+NGAWR
	 bP6tppokAlvpWMzXzHezdRrg5yytsy5wA272LWcjAE1/g3A896VGBFIa843Oe7bpcx
	 HqBT48QQq8eGtRk/Ba3NGITTVjC3l8NG2q/kgrsNP5UXb/hlCyg9AJ+GeTsX9uIXFX
	 IVliAiHZ3yn503/GNEfQ6fuafCYr+4yfzsyYSanqdvenOPrAeK499dPmBDLYIxZBqv
	 0C4dnxkP2ObMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 33098606D0;
	Thu, 24 Dec 2026 13:50:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 819DD3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:50:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 683BE40AE1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:50:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9yE_kylJdC5E for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 13:50:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5AA5E40AD1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5AA5E40AD1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:50:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 8C9C44E41A44
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:50:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 460AF604ED;
 Thu, 24 Dec 2026 13:50:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D53F7103C1941; Thu, 24 Dec 2026 14:50:36 +0100 (CET)
Date: Thu, 24 Dec 2026 14:50:34 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Vincent Jardin <vjardin@free.fr>
Message-ID: <ay0i-oXnjACVkFFZ@windsurf>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
 <aa73cedef2076780e8a53415db78e87fedd7134a.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <aa73cedef2076780e8a53415db78e87fedd7134a.1798102464.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 06/10] package/sysrepo-cpp: do not treat
 warnings as errors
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 09:54:50AM +0100, Giulio Benetti wrote:
> With BR2_ENABLE_RUNTIME_DEBUG enabled, sysrepo-cpp adds -Werror to the
> debug flags. On i686 the narrowing warnings when converting chrono
> counts to 32-bit timespec fields in toTimespec() then break the build.

It's a real bug IMO, which they should fix, but it has already been
reported at https://github.com/sysrepo/sysrepo-cpp/issues/31

> +# Debug builds enable -Werror, which makes the conversion from chrono
> +# counts to 32-bit timespec fields fatal.
> +define SYSREPO_CPP_DISABLE_WERROR
> +	$(SED) 's/-Werror //' $(@D)/CMakeLists.txt
> +endef
> +SYSREPO_CPP_POST_PATCH_HOOKS += SYSREPO_CPP_DISABLE_WERROR

I found this approach a bit meh, so I replaced it with:

+ifeq ($(BR2_ENABLE_RUNTIME_DEBUG),y)
+SYSREPO_CPP_CONF_OPTS += -DCMAKE_CXX_FLAGS_DEBUG="-Wno-error"
+endif

Which is a bit cleaner IMO.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
