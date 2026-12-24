Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83830606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rPgAtjmz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5BDD8811DB;
	Thu, 24 Dec 2026 10:59:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d0oTD7yGq6B2; Thu, 24 Dec 2026 10:59:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 73E288116E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109949;
	b=LN/TPhGhDG/EYb3UErSLG64o0Utl0jWSjpt5Q+oM2t7LCQuHsyTDzVP1iQTijsc9s399
	 FIsb5O5lBeesc9NxkBD2xFaI31Ls7XDt7m/cgj+qJbfYJW/NymSgpOMyrapEVl2FRvi55
	 Ioz5E0GWbQWT3gRRuWU5D+yOl3gr2szLkMPBKWX4HgZ4RZ2s72OnKJFQM2LVfLmrYHxUP
	 n74hwt7FAa2HIY83NIpS5brcYEcAnfAYR13iqY6bAO64hDfy4H5Drb8zD9/JbmQ+UF+YM
	 NweRbNs99PHp6c/VuRHcqbj7k4kiLoP28rkNp7xrN0aLoswK8czWq7YA5FkMc1c1vcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109949;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=HAiaIpHTDT6iufQLtwOzEs/KI0H4dWBimIUSVdAstBI=;
	b=EGKZwHZkqV2BMygvvxP9HIHJovB7a4b4Op7GYfauu+6OEUQlb5cq9Kjh1FM/XQe71Amf
	 Ux67Y++XrqcAAsp2HxZdX7hNonJAFZMrrCMeUYdl2iC+45PS/sLpyjE7nPa9bUHRt9WR0
	 sH1osTsXbTAo9nWIyl3nxZVk1W2XF/+bcgfCWCzoxYr3oQPxDMNRu5glqBHO5HHMCKkoZ
	 8vFts9/0UYA5zz+hIcp6+E4qGnKfvnCHOX0amlu4obnfEZhkfANB8onj+GvpmyYM2j346
	 lhlXq4D/E31GMkD4VpJIP7MkZ+eggYgzbO0OjL2IIdD2c6KExTQSA2GJINqds5bw27A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109949;
	bh=HAiaIpHTDT6iufQLtwOzEs/KI0H4dWBimIUSVdAstBI=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=rPgAtjmzukxaIqU+js1Y+1vxcxMt/XSo2cIXx8OwOW8UqXl2EgPgAMs7rC9TS6bEq
	 KSObvyArScUFRRrXXlhILLKP13d8wM30WsEFeURc0j2dYO2Ro7LQWW++asT0EYIY5t
	 ZC3jhlJCvuB2BYoLafi1Jwen43v6l66u+pClWeUdUAau0tNqNuYfC61Cq0MIbzpI3G
	 RlYzRAJ9wso39NxOjqXH/g0ew5mmPkYVSWSTHUvMDxmiD22qySj9ZxdCmghdBe/A0q
	 WcSP/38kYisk7oHUhOtFAGqzt61HSwHmqaOuLnjBNqNyXQAIQ07zkRWu6XcCuBjSlG
	 oi5BBtY8/BFqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 73E288116E;
	Thu, 24 Dec 2026 10:59:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BEB9330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 21AE160B92
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sV_Dy3li4jsz for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:59:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F3355606A9
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F3355606A9
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:05 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so20153055e9.2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:59:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109943; x=1798714743;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+GzpFwCa63F5tKBPUgAXS/bJaUyfbfN86/crUqPjqiQ=;
 b=YMx+4F+qGyRRO7u+xmsAVuxm5lx6EcjpgxU0w6Wf2NGR1mlvnI0db7wYlXIzCcWR3D
 m9ej/nieisM2BKTkd9fHhyd2+DPcWSPyAbOHrWoXX0wEB8SJ6meJW4LZAE6QCYp7nB4n
 SUNdARy/whOxGSPZInYjPsjZEGODNAMxfF6BAViO6G48iQhRuIewJy9pUt6KZ+yoNA9q
 22hOE/Ce71FS2efEJyktcPQtjxY9Pr7W0TFH3Rql4dP8tvqMzIJ0rTMDoivv/cR7YS/l
 7KNqPjUhzFvox3QehOp6qrAaDDBYXe7XdcBospZ8io3f5p1hjE+W06YulmucxY99utSc
 jptA==
X-Gm-Message-State: AB4q+uFgBPAYf3AqfCQs3Zrz1dnxVfpELQoHUKSuv0M+Wk4iVGShfONf
 Fd/QtzTou6LKAGR2zTp5VTGBs2WWbDOPNOhU6eEwMpWj/8ma8gcjdIl6/NGXBG3mCoPK8HMWoRc
 WKo+Oagk=
X-Gm-Gg: AZFdTZd09yAUYim8rtlXdtVgwBY6zfNoSY89RrJq7OeaoTUVheuH52+QT/x0Dcd55oQ
 QvjLWD6BU8O64O6NrxHesUfIkWBqICTr6Wyt50B3gUldvloV7ABZgxHIvPzA0OcjJmlqWRv9wei
 2VCBD5fwe9RTk+Fp03coRHpkL8l1zCrz4qSCfYpeIZmMMxA/L2dtJhwbZC+Fwofzp5kUPUSWaTm
 9G7kQVjh4j11qLtF8hjdx/Vl0eELTRJPRO0maPWzvjwGgGP1wZyVdWpqv0m8bezOsJ8EqEw6B55
 OygH/SlcqhRJ0OXmA9yqgbIyMXt0Pj7xmWT0fzx+d7iFOtD9DLY2iFXXkyriaUDZklAZGeK4Tb4
 y2uV/2GRQjTeMla0fVPPVMO9/STfH3jgCGVDuY46PU5skMukJpvhFKk96Kl/ectBJtL7+3O07eq
 /aRZlWrBUWT59z8PyEUZ7z9EFf6MFBF1OIX88wfxSQocvoGoAi7ADG7EadLfc7tjUf6iTVb2iEH
 RlkSVamrZEBruud8KGXHoYrSHkM9pSvJMWqElwTHrAs5c0WJT+H5XA/Aumgiu53Cirsgz+0RfL8
 GNvc5YpaHb0lyAIS+4HkQjMfYwVJqXFkh6P8JvVdu09wbGzezcoE
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id
 5b1f17b1804b1-4bdcf8b913bmr141005785e9.26.1798109943562; 
 Thu, 24 Dec 2026 02:59:03 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101cc59sm391029945e9.4.2026.12.24.02.59.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:59:03 -0800 (PST)
To: buildroot@buildroot.org,
	Bernd Kuhls <bernd@kuhls.net>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:59:00 +0100
Message-ID: <20261224105902.689773-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218204742.1263386-1-bernd@kuhls.net>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/php: security bump version to
 8.5.14
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> https://news-web.php.net/php.announce/521
> https://www.php.net/ChangeLog-8.php#8.5.14
> https://github.com/php/php-src/blob/php-8.5.14/NEWS
> 
> Fixes CVE-2026-151113, CVE-2026-150630, CVE-2026-150739,
> CVE-2026-151070, CVE-2026-151083, CVE-2026-150690, CVE-2026-150691,
> CVE-2026-151055, CVE-2026-151056, CVE-2026-150728, CVE-2026-128988,
> CVE-2026-150185 & CVE-2024-8928.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to 2026.11.x. Thanks

> ---
> Gitlab pipelines passed:
> https://gitlab.com/bkuhls/buildroot/-/commits/616b3479fe30a9a5596472930982d5026e0e1d56
> 
>  package/php/php.hash | 2 +-
>  package/php/php.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/php/php.hash b/package/php/php.hash
> index e9982a160e..f0ea67c9ce 100644
> --- a/package/php/php.hash
> +++ b/package/php/php.hash
> @@ -1,5 +1,5 @@
>  # From https://www.php.net/downloads.php?source=Y
> -sha256  607602acaf0c3061818e9916ec44a058e8b3d43959a83862b9cd3ec7bf5b785f  php-8.5.13.tar.xz
> +sha256  1aa2b57cb65747377cb76c54c21780b6fb5b1906af431f8e2812e5ab3435e17e  php-8.5.14.tar.xz
>  
>  # License file
>  sha256  b42e4df5e50e6ecda1047d503d6d91d71032d09ed1027ba1ef29eed26f890c5a  LICENSE
> diff --git a/package/php/php.mk b/package/php/php.mk
> index b91c6f9258..be39045602 100644
> --- a/package/php/php.mk
> +++ b/package/php/php.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -PHP_VERSION = 8.5.13
> +PHP_VERSION = 8.5.14
>  PHP_SITE = https://www.php.net/distributions
>  PHP_SOURCE = php-$(PHP_VERSION).tar.xz
>  PHP_INSTALL_STAGING = YES
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
