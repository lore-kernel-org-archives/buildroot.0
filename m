Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90B9606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RuNJI/1U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XNJooE2b
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 80A53406C3;
	Sat, 26 Dec 2026 14:04:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9r_Br4RyateN; Sat, 26 Dec 2026 14:04:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 164B040640
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293878;
	b=Fllkc3uFmFOD9+8gxxJFfPCVozlF4I/VVZ16cUiyX6szFT32s9DdhgYn8JXTI2BqKjZG
	 2WgOZpIxE2vqDqLUyHjkFixtF+5bj2Y0RJG2XTQSY5VvfDF25T0V7SNpCVabUXiFD83sF
	 yfVWTWJiM7hMPrfLL+W3jaeHdnyeIKlHnd3ZaPZ5u5NnhAqwbY4TPgIv8Ic/5MkSSVd9G
	 qkWXJK7899TS6nWhC66IECJ/mX2GeE8nPmPyMAecmK/ZNcDrLgHqYcw31jgXSw+lKboZJ
	 6OeJhX4huBYHTKMiEMEkHzFGFVDUDXYeJKfzdIldHOTJcSh7Q+WVkhUls9BnLYPyHbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293878;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=tggI7XdlJntA0GjGgac4/LNIihWSfYJ/KF0JYR9EOn0=;
	b=PLG9KbqmbonqxoNxLfq1yKMK/Dx8NgVf4GEiVyjXkP0DadRMtzrUuSdoij2Zk1f7DxZp
	 FOgCYzO3tTUgV11po8H6+/BmVPA/t06W5FPi0vmDcVKBvOaUtPWBp+V9rkmkgSOiM+Zd3
	 Rat+NgvDvvyD4CZwUcNfNqZ1JcJmPJ0PNJISv6y6L2F+Q2YNw8uqVSSYHA/KjS98WZ06f
	 H/QdB4YXKQjBWDNfpEO8im4G1gwmcgV2l0B1YQAMa5mdq8UdPxLXglOZpkSv4YHm59cG8
	 oeW5TdM4EZe/1u5xWPjK3CEw+l0I34U4AUU0IR8c14cPyNMqAYNVTypeyW64lHaaBSQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293878;
	bh=tggI7XdlJntA0GjGgac4/LNIihWSfYJ/KF0JYR9EOn0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RuNJI/1UQxpvFlATduoAKQT9LmxMcTrNkuiNhSla5qgYBnrt9njZo9LLVvAUScjy4
	 n53WAe5r+ZExN4HXx2vLMdFoxKvyF4IElheNrZ9yR4lxiXoZdMTaHypxN8lTLLOAPx
	 CM8ZiKGqB/VzPVwsqvwZ6HWJub2RUlketfFATWiHtOIFuZ59KPAel2Lzf7XL0WMUrd
	 5lTmF8UnnzejvX3m5SYtP8urmzBrToiznU9vKExkv0E5Z9Ek07gb4DVCdVRJBirspy
	 //Nn5UJt818O+YG4XBu8zQ7/3lsTSEY1d5Bex8UqyMKnL0g2ceCm1PYlh+5vGS6Kll
	 u6yzh2mHkx5rw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 164B040640;
	Sat, 26 Dec 2026 14:04:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 15C012F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EFF3D80CFE
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i1fXKDvw-Frw for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E9DB080CF2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XNJooE2b
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E9DB080CF2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:33 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSNpx7VrWct6mhSNrxIJ8p; Sat, 26 Dec 2026 15:04:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293871; bh=sKPRVWiQy5njQQMpG7hZkcOK9rgyA7T0AE4Bul1cTnY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=XNJooE2bUWzh/r0w/TdE2RmTY+hZOU6b7qRMGt/9OhcFsbLhxprWszPryiH8wphOG
 UDx5JEV3qLDm5Ypj3R2OV6XYR3F6a5p6NTdY8VERo2qbw89DZHmYTO/AVre7tsOgaR
 dxpRwY0pXJPOPKT2SGXZp+mV2zkE0T0lFJHxJG5/ejF95I1Ye87JPreXuOsNyES9TZ
 ansnlv+7L97PF4LM5SH9qczNHXD5Y6gfjhGwR517Bm+qnmfvQ6HlKOM3SlZpki/HDF
 GIFNsW5heCScXb5ddga1xsrDyYSf2UwQyxrEz2hNqSuaJYNuOXHt6jpJcqXfY6dlxI
 fR/D3QgBndMjQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org
In-Reply-To: <20261106163355.833305-2-thomas.perale@mind.be>
References: <20261106163355.833305-1-thomas.perale@mind.be>
 <20261106163355.833305-2-thomas.perale@mind.be>
Message-ID: <179829387136.2885404.3336380947805095749@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:04:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPCFRum5Ssx7/pooHGkA3SA0WeE8HEdXeRixtsRw0LMeoJwIyAiCjfnk1MjYiC1i+6rO8YDKm8d2yveZCTRNtXENl4mjKc9dXpwkezkcS6h+igYLUT/O
 rAdcvcOirnOY2pDA8RN1UFm/rYVeWU+H7mtWlUobGJJ+DN89WNsT981jSWZZfff8Qfa3+kHZUGKECokpTQdqYRXX/gSy+vYvuYerqd528dNPypD07Z1N4g+o
 +AqiYBCPASsvN39HKVa0lHg2ayKnjD6DOvB1saZ4kS8=
Subject: Re: [Buildroot] [PATCH 2/3] package/strongswan: force libopenssl
 usage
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

Hi Thomas,

> +	select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL

I checked this independently of luaossl. With the OpenSSL plugin
selected, my LibreSSL configuration switches to libopenssl. With
the default GMP backend it keeps LibreSSL.

I reproduced the missing EVP_PKEY_ED448 in openssl_util.c:163
with LibreSSL 4.3.4 on master. With this patch the x86-64 glibc
build installed libstrongswan-openssl.so with
a dependency on libcrypto.so.3. I didn't run an IKE exchange.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
