Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84AC9606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GRwTTkf6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=brn1G8dq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2219860B0C;
	Wed, 23 Dec 2026 21:25:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JYikFWssGCoN; Wed, 23 Dec 2026 21:25:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2335860B27
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061151;
	b=q4tK9n2vqhwgEl2uAQ25aagMDka0ITS/ZDvA2udCTKrfcCjFocqYmdrC0P4MqZP0LRqY
	 ckswPUsdBZG54p6B7kyg9ukjgXP4J3BUydIefBlQIO7N76YcRtaVH6QWXsskz1YQ/0BjJ
	 8ULjA6a0JeJnVzsTUMnktJDZjOzZ3nS1v1oxe6IuEhEJBlVTCJA51HN/SdFSp3SVt1dEW
	 EYfhL9Vk8M2We7fWi8xjOUGyqMFU/e6+AZhyn7IBJ/3P+B2+XxcypQ62yf1GgMojDN3g2
	 w7NczuS8guSsU54newO9dF7HqYQnKYocywTf70jsfEPTIUT9PJ8NlEQ9mBUM9XENoIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061151;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=kyWQV1KUXI/ILqjp779ytVBTalaBm+1WYrCTQEQlgc0=;
	b=H3MpickzNKz/tJhi+a0RMBILVKYvYspTKJx4ITQejrNK4dhWeq1yoEmCJjrOg1Jb7YdB
	 4pZz8W3WVoBwfudq9iV3h5KxxkoRqWGPzYqGZfJ582hgpFWfeGgyH3xs+WsJY7+m74VnZ
	 gO9uT8dJ0XCvP5eJEL6j/6nSBBBa5syNBaMqrlSCH0qb97qlc+wdt+ORulyUe8CaZ6yhQ
	 CflgrHO1JOKC8C6B9hWm60hBwRsQ/5jBlSMEgiLEE1AA0BYSonFFSyO0m8/fHB36kt5b6
	 a6EVUaymbVGI25HE5/qKJgm+vkM/QqdMaKduK8muJ4lC0cLBihlsUQedKTy1dmTSAHw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061151;
	bh=kyWQV1KUXI/ILqjp779ytVBTalaBm+1WYrCTQEQlgc0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GRwTTkf6parXm+Kg1Jfxt93lrler9aZfxBBe7D622A1PaahbhCFRYP1qOPxmEhOQ0
	 1V8RLewcp/siGxfXOXWAgvWNnNqeAcqj/yJr7iP/tO8m4OW4/KL6m0uXSHX1MXu5P/
	 Z7XddomwCL92wqYKmIddJpRIugYe17ZF+U/x+tTWIkZC8DJSVluyEG91DOa+z9AngO
	 bqnI8jqJSVYvSbnRHXc3qpuezzvz5wXRA7Y6SFSA0SYNWeTSon/bQ35L9YN0pQYPw7
	 j2lniU8pBag7ZTxAguDcazup4K1ySq1/d3ED/0IHCMjGMxdsHT/2dvcUJhy8aM8IM5
	 l72LOzbkmEHuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2335860B27;
	Wed, 23 Dec 2026 21:25:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BF5502F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:25:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BBF5640B7D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:25:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hUs7jfWT4wr8 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:25:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C544940B6F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=brn1G8dq
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C544940B6F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:25:44 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTq7xpYhNkTaPgTq8xQiUn; Wed, 23 Dec 2026 22:25:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061140; bh=TboOni9MG6vncSvQq/nSAPFqqugG8HjbxreILHjTScY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=brn1G8dqxeTJchNTrz6OV4ASEy994Vx7HoJLBMbPhJDZTkKWmmHX6KLCSmBCtlZtJ
 DXGHNLwVJtoj/Avma2smM3Cc37P/MDlwFEvwLI73w6Th4pLixXxITnTdF0T3YwKgL0
 VVnuQIx/MltoXwnsALYgjMuHiMOzuprlh5g4IvrQn/6mM2bU5ou633Q1lDyk9DXxQJ
 6MZjOlnBW2CoRvqqF4bCP+2YVyQMriWaFchsikom9DMGD6Z5393eptz/hmljdlIoJQ
 r5UPJofSMzU78qJlO+qgW6wIKcgOZRmTzZHy+8bM9rGAHNVYRsUGAHCdknuQmsB5aV
 QEDK041vKGA/g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Steven J. Hill" <sjhill@realitydiluted.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261005223427.359874-1-sjhill@realitydiluted.com>
References: <20261005223427.359874-1-sjhill@realitydiluted.com>
Message-ID: <179806114081.1039469.13971813959298496535@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:25:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfE+5rSakwAB6z7Pn4XpNMQ4tWL6tqv1VCHOZ2LroC8pLlfPsOPDEqJlQUoFyVW7An0ihoQ8OG/FjTiBQtpwVZy2Ndmkc5iS6S4LadgbvnAWS/Y2Wqinl
 bI+s8Kc6YfclvN9zEekdaULWPiPsxx3mjfc/3eE7iPb7Vq+oH1944pGLgGg+y22GR4cjK94iARbA6BpqIL61VTA8eHsaG0pxFAwR+mizzvkpbf21JS1dtFCl
 DpI9rUQoNVZrUNQpXFsXDx17VZ4I0BHTmDyp7rDJfFU=
Subject: Re: [Buildroot] [PATCH 1/3] newlib-bare-metal-nano: add new package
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

Hi Steven,

> +	select BR2_PACKAGE_NEWLIB_BARE_METAL_NANO

I enabled the nano option for riscv64-unknown-elf. olddefconfig kept
NANO and MULTILIB but BR2_PACKAGE_NEWLIB_BARE_METAL_NANO was missing. I
could not find a source statement for the new Config.in. Please wire it
in and reconsider the default y if BR2_PACKAGE_NEWLIB_BARE_METAL, since
that would also enable it for non-nano builds.

> +TOOLCHAIN_BARE_METAL_BUILDROOT_DEPENDENCIES += host-gcc-bare-metal-final

The commit log says the build will be enabled later, but the option
already pulls in this target. It is still unavailable after 3/3. Please
introduce the selectable option together with a working dependency
chain.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
