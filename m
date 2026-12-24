Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B206F606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZPjRlDIN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fWttBXqp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D38360B92;
	Thu, 24 Dec 2026 00:04:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Arq5UiTBhbcv; Thu, 24 Dec 2026 00:04:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A3A9B60BA4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070656;
	b=DQRVBBrOIM/XOq4Op+CQyNuaK2wDnIdF0nz+Mt22p0z7JDnkDOb6yk76b+7CeQVVhbmT
	 GYbiS1xy1iEkSv274DFemEfse14jI86bFk9kKKAJhwhNGdvaIuAjVIzaeODZJ34Mrsfpr
	 8aHQunyteoeDx4eZw48QlbqKeucHXGcm1GS3sLPCBFrAn86hDePlYmV7c3bPxdkImhtnP
	 nnE9So3QBzXJHe3lA+NW4jtZiluyeAG9C+owE5KXPwUbLivCb8HFaEngXsi7pI7uO6gsY
	 ZJr2CVukNFhYIuqSoqJS/DudWX9wJjmCYFQxhNy3XQsJgOjcTlK+dKQpYoFevtLsCKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070656;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=w0+spFxSYTu188oTMeTXtl04fbONzVb7GLykOxm7ZPw=;
	b=hZ44gKRjakk42vBSXCQPL6mciKKI/M6CztZvKosySDrCbXNbmrSmKvp9TFOVvj9Dgrfi
	 4IjCHhwk48+JZKEdoY6ZqwZeTYI/mSESAYFNt/Gd6OfxA84K2CuW1sHKvTmHezUOiU5CQ
	 /dupuZzeddtjyG5ME0UrFQW6Fw9LLmfvmysA2E65aK4VXIit8kxUQBJy+e9u9+SwNXv7r
	 9YV/hxtLuvTalwZ4lLTxWzozkTIWQ6ITOufgvlLtnKZR5Jm2GJ5Su+tdb63bf7to7lcGq
	 ocwRf24tGJrM2T9KvbsR01vBh68bnPA5MGdE95fgnoUMQKCpNKfWMHpcEss0wQlidVQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070656;
	bh=w0+spFxSYTu188oTMeTXtl04fbONzVb7GLykOxm7ZPw=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZPjRlDINiZF6frLtc+fHEbg8fojk/TveY4YpO/stQ7ZcOkl1lZlGepgBdyUZkbW2K
	 1v4UtK6lZlqgoLvdgProPfPeuJIz9MQMmdc1qqsSpzG1hJ77wtumZbgBrKrrHWYDr7
	 3DU/5649MCTUuB5Qkg+mFHsMJCg9i3hOArElMBEJ0EN7wyK48sdV3PPw3Ep1/w8U4d
	 IDa45IMliAWRpWB1S8di9kS18jVPuhberPHKn31GQ1BZslcYCqEH4VyZWTr0RZ7/4k
	 ezFawCS5zrCivh381jU2QBsB17QMgXdJAxZPgOlBaFHLORHyN5mrGaPGaAg8+QXWPl
	 ZblRfnbkKHDfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3A9B60BA4;
	Thu, 24 Dec 2026 00:04:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 36D352A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 289FD40BC2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BKFjujQQjKvJ for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:04:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2520440B87
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=fWttBXqp
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2520440B87
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:13 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWJXxqAvNkTaPgWJXxQv1g; Thu, 24 Dec 2026 01:04:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070651; bh=dF4nD+0bGKskhJgM1l8GmhRZlGsGuN8V1ksqE1WJOAU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=fWttBXqpfiMH848x/r+jjdPo3blVIDhwwMuNxP7Irja+Cws1PiR4qZwl10BIMMbQ+
 GunJjZPQPs3zICmP5x5x79r/XqXAaN5tvJnv/Dh7PJzEmibXw4bPOfJFlqYrKGXaBm
 xRe32JmAXDbeVDge1S9mbKOQSHp8LmRjytqPnWqn/DGEXkSoezME5SrZbl50dXDRA6
 DAe0zKHGsYFDyFY+vr9L7Eu5Kr8h6MTlNK0agmepPPGk8vmBZtRbXO0/8tzA9MHoHe
 VEcuKHJFdl7c1Z8DxuPPKZn0CHCA1Lp/HALcBpLBy3ojUlWdn+gkmriYWatqCXDM/3
 M418TPDnmDPkw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20251223221507.62183-1-thomas@devoogdt.com>
References: <20251223221507.62183-1-thomas@devoogdt.com>
Message-ID: <179807065173.901642.871074434311063827@benettiengineering.com>
Date: Thu, 24 Dec 2026 01:04:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFQDmciCsI+3KN20jCBv9yTVYfJoK1X9OqmRJJXAxarbnBnf5liy6RfRpS2Vtki/6jLc8O48TMB2QDpr1trTTh3m9gf047MiQ7/MnYWKJoURMHwhJhcd
 NeX9O4H+DK0VCom2/BlnWZyyoAp3NzrmeLfmBl/piXm7GFf8Y1b9a9cDF9W/yn/y0Hl9rOGQ3/CPgYFF3TeFCTIRHzJ3P85VaB/cEjo8b0/xq9zxD8HJa9tA
 LWqkhjz3Kagzxh0Y9rg5J45hIwZgX0JzLpDHQVvm88U=
Subject: Re: [Buildroot] [PATCH] package/efitools: new package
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

Hi Thomas and Hendrik,

> +config BR2_PACKAGE_HOST_EFITOOLS
> +	bool "host efitools"
> +	select BR2_PACKAGE_HOST_GNU_EFI
> +	select BR2_PACKAGE_HOST_LIBOPENSSL_ENGINES
> +	select BR2_PACKAGE_HOST_OPENSSL
> +	select BR2_PACKAGE_HOST_OPENSSL_FORCE_LIBOPENSSL

I applied the host-gnu-efi patch first. It adds a make target, but there
is no BR2_PACKAGE_HOST_GNU_EFI symbol. I could not find definitions for
the three host OpenSSL selections either. The host dependencies are
already declared in the .mk file. Please remove these selects and
describe the host tools in the help text.

> +	source "package/efitools/Config.in"

Please move this before efivar. utils/check-package reports the ordering
error here. The 1.9.2 archive hash matched and all 19 patches applied.
The x86-64 glibc target build also passed. The host build installed the
tools and cert-to-efi-sig-list printed its usage.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
