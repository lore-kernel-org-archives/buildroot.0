Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE2B606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kG4aEV5O;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=abLA+0Q+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D3DC608B9;
	Wed, 23 Dec 2026 21:50:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c-UsmTjO4cOw; Wed, 23 Dec 2026 21:49:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 373CD60AAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062599;
	b=TgkpZ+XONdPL01CIesPGcTJzmPLro+murAmQM/psS2ZC4PFTa2TLHPT/70nk2XKQ61E+
	 tgnvH86VTdLecnr+14WVUfj9PSziJZ5PgpHxBViXdYoZDz/ZYDPelUUYQqp3OXO3PsD0t
	 Bm9F8GxmRCCLULRVlHX5yTOohePh5AhrIJYx+23zpiznWAEihPG4R9T5uc9YyXAe9Wzor
	 fp41mzYQNH8WvgsJc5TUmhC3WjP2+o1JdryMY8/g3i8EgwimbElFLrgINw8QwdI0COZbE
	 CH79EvJbgYW8YI6kvkm7FpCn+hz3qWU8piEaRNdLwM0oqi1WwMsJGG1huCkpcs4SGVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062599;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=FhtSX8rkkXwVWJ1ABNHiQJIAQV4YjZMR2FFlB+JgIuE=;
	b=Dwwteg0aVkjxD2CC72FDYEMsiW28ZQMGu6nqHzIz1xbqe3nD2yD0M10e49pBoo/p/Acu
	 yRWyUviMTbMVd4Mns9ac06QcRgxwRsxb4XuhfICM1gqUQGiAVHR62RIQaqpPFSoH1abKu
	 +pe2GihynCsEUkBJ1OFIXczkqiwqMq1OPglGfd5agcApJGs2zUIT3hiQyPY9xTOp4HbbC
	 WWDQAuxAEUaP1AoSBBC4OzHEBHec8PEJLc8qWGTiWHk8BUbYsmAQQvzr2CtrfcLdhx1+K
	 vueOZsHkku2AksiKcu7xzP9ZnqU/ntbsyZCajM21yJ0Ob6KiY11FqTH3E6ctkJuwxWQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062599;
	bh=FhtSX8rkkXwVWJ1ABNHiQJIAQV4YjZMR2FFlB+JgIuE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kG4aEV5OuAH75TXVkCotYCUxoIThzhn5nFr+WGpUKAiNUYiaYtaUqb7whNMKI5D8A
	 E280ZdIErgXTVrd/lofyLGfY89TtfqY7F9D0Qr/2BQmJb+jDe0m/Cn6s5/tk43AJJx
	 LHEZG+4zJCmfww8PNDuQjiEyKpuxj4YDanzTPAwg3+PHqm/WgK73hKLoESbI0dw3V4
	 5XrbeiUKrZWP6HpSIzGEMo0rwxoERakIVi5BsGF5y+ASId/su2IBgKj9mJl/tNVDWc
	 7VpWcs7VrJaO5WE8qoIUhMxkRGwUSq3n+hOBzjjgclIwo4+k6P8TyBNK3J+0a/MKS5
	 chhnEzr0xY8bQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 373CD60AAA;
	Wed, 23 Dec 2026 21:49:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EC9BA2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:49:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D2F6980F59
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:49:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UNb0ojTSQwht for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:49:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C764D80F51
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=abLA+0Q+
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C764D80F51
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:49:54 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUDXxpeQxkTaPgUDZxQkRF; Wed, 23 Dec 2026 22:49:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062593; bh=bJsBh6j5cT5T4Y3Ltq4P1LJKLA6t46zV/8jl3Dj/KjY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=abLA+0Q+lfWQI8JCB1k6L57ffbsJgrk7GM7pIyGJektzNKH1IVNbXgEti5QxOWJcr
 IHroMavfjE4Xjpa4P2MBfiDtipP2IAMTfl2kmxGRjmwuO71Ju0f49kHWr4tJfUxQee
 ASqq2/ExRKe0n48oV24IGnCH04PQXowSLOLLtjqmOVno3nNCUc2NIwCFvuX2nO+uYo
 EKhoWPPTM5n2n4+UuLvstjlx/Gj8qlx1LE1YKGZmoQE1oXWhn01OWES7l/ejSE23TO
 +CxNxxtth3oDzrsz9v07v2gSDrjbbh2kjgNvHyNAyKEVFv1t79l9URJ0nSFlcez+k0
 f98b0AHEjcNuw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Lukas Schmid <lukas.schmid@netcube.li>
Cc: buildroot@buildroot.org
In-Reply-To: <20250106193118.4131-2-lukas.schmid@netcube.li>
References: <20250106193118.4131-1-lukas.schmid@netcube.li>
 <20250106193118.4131-2-lukas.schmid@netcube.li>
Message-ID: <179806259304.1821916.15110405504764840292@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:49:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfO2iYVd8ILNjMEcQIuVwDjrxhLoMldYCwp8ZksCMwJOBD6rM8/SVqT3y6Z+RaeEfOgokanDGGR3zFicfiCLjGtuQxbBo5cUwZjrsJvz5WUysQc9p7X4M
 OAW3ylUWEEccxjt4DA/zEyKpym9HOeS59N+NRivV0yCm51+yVhoUvNHQAqrEibBEn0+sP/t7Lwi+K5xczSSTeYlgA0j/CLSyY6mTOQ5YmNcA4K1H1DmnZKHj
 Z/6lu9zwNmzojTgHnIsQALlXnL6wdQLzhBNmdQE3GVQ=
Subject: Re: [Buildroot] [PATCH v2 1/1] configs/netcube_kumquat_defconfig:
 new defconfig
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lukas,

> +BR2_DOWNLOAD_FORCE_CHECK_HASHES=y

I tried linux-source and uboot-source with netcube_kumquat_defconfig on
master. Both stop with "No hash found", for linux-6.8.7.tar.xz and
u-boot-2024.10.tar.bz2 respectively. Please point BR2_GLOBAL_PATCH_DIR
at the board patch directory and add linux/linux.hash and
uboot/uboot.hash there. Please also drop BR2_TARGET_UBOOT_PATCH if the
same patch is then picked up via the global directory.

> diff --git a/outgoing/0001-configs-netcube_kumquat_defconfig-new-defconfig.patch b/outgoing/0001-configs-netcube_kumquat_defconfig-new-defconfig.patch

This adds a second copy of the submission to the source tree. Please
remove outgoing/ from the commit before sending v3.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
