Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0AF606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CJKnD25I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=lHYVUhXE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6739D40AA6;
	Sat, 26 Dec 2026 14:06:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dPXXtx8eLVDc; Sat, 26 Dec 2026 14:06:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8E31440A61
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294017;
	b=PwoXsBzp2DWBppfUcbTzomot1Y1B86dpEPb0JFiY49OMw7PT/UwY857WDGKSkNNuGpDY
	 A5DfAzJkXWKNsuhaV2PBwhfR8+fuAK+QGAbqGtQc7sRdbHEoMjfECuZLMmUfzPw+6VlD/
	 a+JQzsg48LL1x9jJLDW3Qt1zZx6mrjUBaG/AHMowsUWnm4oVik4m5R1fmpBSEIdXs8l8W
	 Uh9CY0uGc4VD8I4lkCs5xrW+AJ4Jb6XGqAulJg8sOj6PiObyUzzE/jZa3XGXI50FU29z1
	 COHYaxPiSP6J2t3azbCrDEjjndbZteJLtWQtoQOxUAjGa/7Aza/rrbrRn47buPEBiKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294017;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=H5rbvovhttL4WWDHjWHqCoiQLOOTxSpHsItCwUMURjM=;
	b=Ilc0/NLVpZM84itf7n7gCAKDgUPFfwCcCMBlEVKptueRlY26FQI3CtmkzhStv9YYttmX
	 HdLqF4uMgyb6rjLmn/1TG6XuhE5q/JKcsXQZwwqa7mC9fL7U8M8vaAmpS9TTn4Jo8/a38
	 aCwj+T9WXKCYkQnJO5/MCy9weAgHrhboAzUv2bKpyv7SrrUFK2DQm1yDaz1nJitwKfq1W
	 svVcdYk8HfmXFpOOYWNNrKAiZAgnajMDZrgYIDCtgOhivPy9ocgVS7hUVsent5uz6XiHX
	 lYJYMMB3GEf9oEl+9IRXrhhC2vwkacLxC8l1fqD7sjbglkOHULkf1pq1U0fpdu50KOQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294017;
	bh=H5rbvovhttL4WWDHjWHqCoiQLOOTxSpHsItCwUMURjM=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CJKnD25I9SmGtiWOOhPXhb31UMq8stGslvhrjo0S9X+aawKKJnUkygsSn4eGiSgc2
	 Q7xY21akb5a1VyaTMf96MQTyf31lwnXOanc+Kiarcd+CBlRlalvwxGp1oSuaC0qttY
	 racaT9RJl9amb41l+x3o1UKr2F+EiLwYPv7eEuxUIGO/iZ7691y93SH0sPugUMrWyi
	 oTIWHLOUTNn34vXneoCL1V9bDeHmEEXuI4b6awaK25PPjvPFxk7Waxr34/1/Bt3rZ3
	 lQq9ZWsemuEOiAkIZTTnW3TbDZqPYG/p7ZtykxE8SDALnH19293OD6ZnadobkYM+pA
	 wH35Yp2QN4p7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E31440A61;
	Sat, 26 Dec 2026 14:06:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8BEC51A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7DBDA807E0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DDbu5xM_91Ar for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:06:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8A4A380A7B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=lHYVUhXE
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8A4A380A7B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:54 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSQ9x7Wvact6mhSQAxIJac; Sat, 26 Dec 2026 15:06:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294014; bh=MOzG3qTSGGwk1IRUaSMY+75eghpNRo0I/YDrPwXVoFQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=lHYVUhXEeYAglaUYCtdD98ou/vWK0iKmgliEIVNXrW6cvK7LMAMQPgsaSZ/BVS+Y5
 vPUMncY+wKkOpZbTc4or4IWQxEcULmUGsk9GoHZXSUpPVPKTrgOElnxVUHZXICUsF6
 CJCUeXYOkTx9/w5obv2U0sMW8vkmVfv1tPRxTEOl7Vi5gqe0L+z5WSOq7pfWsEsptY
 prQNVLAW1Q4PKBzrwst7mqLshHJ5vqob7/KAUXn2X92+KTay5XVmeO6avIV73vtwHS
 5slXIcJotydn8cnZpnzC2Zej+4mLpgiQn9t+/GOPAHzZQwEcy1lQYOWTz19rVJThNP
 trKwZhiFv4WUA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: florian.fainelli@broadcom.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261028213744.511429-16-florian.fainelli@broadcom.com>
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-16-florian.fainelli@broadcom.com>
Date: Sat, 26 Dec 2026 15:06:54 +0100
Message-ID: <179829401415.3112765.8139348987455560066@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJbB4NtC+n5VoazITCIyuVlPBHohDmx+G8ZlDypDc9JoSaiJ6KaUQIZlaIkd4N9qphfAqFobFikNc5RmRIomfIoaNSvSyn2Eub60jPzZupMIqQWYbLfU
 FtZtmw+ncy6fun/5eWyAXPXjqtYD91iY2j8AyJ3NbmBbXjudTNX8QKRMhhNoJBwYfivQd80r6aVreZUyWCddmCWZHOMvqX9miOvlwby49jPASeVAfL41kQ5Q
 JU0zNPWLdbhPrV66cXLmtdQ5tLvoJoI6Nl72PAqkHK1ztMMOVcmNAgvmeZi8njpt
Subject: Re: [Buildroot] [PATCH v2 15/23] package/libtool: also apply
 libtool-patch to host libtool
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian,

> -HOST_LIBTOOL_LIBTOOL_PATCH = NO

The host and target libtool builds passed here. There is a second effect
in pkg-autotools.mk. I checked fbv and its pre-configure hooks go from
AUTORECONF_HOOK LIBTOOL_PATCH_HOOK to just AUTORECONF_HOOK. Could we
mention the effect on fbv here and point to the patched host libtool as
the reason?

On 14/23 (package/libtool: use post-patch hooks)

> +HOST_LIBTOOL_POST_PATCH_HOOKS += LIBTOOL_AVOID_AUTORECONF_HOOK

I built host-libtool and libtool 2.5.4 with the full series. The
timestamp hook is now first in the host post-patch list, ahead of
UPDATE_CONFIG_HOOK and LIBTOOL_PATCH_HOOK. Both builds completed. Have
you also tried reconfiguring after touching libtool.m4? The old
pre-configure hook ran again in that case.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
